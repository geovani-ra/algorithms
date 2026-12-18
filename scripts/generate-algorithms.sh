#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "$script_dir/.." && pwd)"
source_root="$project_root/src"
output_root="$project_root/algorithms"
algorithms_file="$output_root/algorithms.csv"
readme_file="$output_root/README.md"
languages=()

declare -A extensions=(
	[php]="php"
	[javascript]="js"
	[typescript]="ts"
	[python]="py"
	[csharp]="cs"
	[java]="java"
)

declare -A language_names=(
	[php]="PHP"
	[javascript]="JavaScript"
	[typescript]="TypeScript"
	[python]="Python"
	[csharp]="C#"
	[java]="Java"
)

if [[ ! -f "$algorithms_file" ]]; then
	printf 'Algorithm CSV not found: %s\n' "$algorithms_file" >&2
	exit 1
fi

if [[ ! -d "$source_root" ]]; then
	printf 'Source directory not found: %s\n' "$source_root" >&2
	exit 1
fi

for language_dir in "$source_root"/*/; do
	[[ -d "$language_dir" ]] || continue
	language_dir="${language_dir%/}"
	languages+=("${language_dir##*/}")
done

if (( ${#languages[@]} == 0 )); then
	printf 'No language directories found in %s\n' "$source_root" >&2
	exit 1
fi

find_sources() {
	local language_dir="$1"
	local filename="$2"

	if [[ -d "$language_dir" ]]; then
		find "$language_dir" \
			-type d \( -name .git -o -name node_modules -o -name vendor -o -name bin -o -name obj -o -name dist -o -name __pycache__ \) -prune \
			-o -type f -name "$filename" -print0 |
			sort -z
	fi
}

find_sources_by_stem() {
	local language_dir="$1"
	local stem="$2"

	if [[ -d "$language_dir" ]]; then
		find "$language_dir" \
			-type d \( -name .git -o -name node_modules -o -name vendor -o -name bin -o -name obj -o -name dist -o -name __pycache__ \) -prune \
			-o -type f -name "$stem.*" -print0 |
			sort -z
	fi
}

to_title_case() {
	local value="$1"
	local part
	local result=""
	local parts=()

	IFS='-_' read -r -a parts <<< "$value"
	for part in "${parts[@]}"; do
		[[ -n "$result" ]] && result+=" "
		result+="${part^}"
	done

	printf '%s' "$result"
}

to_readme_title() {
	local value="${1//[-_]/ }"
	printf '%s' "${value^}"
}

markdown_cell() {
	local value="$1"
	value="${value//$'\r'/ }"
	value="${value//$'\n'/ }"
	value="${value//|/\\|}"
	printf '%s' "$value"
}

csv_data="$(mktemp)"
trap 'rm -f -- "$csv_data"' EXIT
python3 - "$algorithms_file" > "$csv_data" <<'PY'
import csv
import sys

with open(sys.argv[1], newline="", encoding="utf-8-sig") as csv_file:
    for row_number, row in enumerate(csv.reader(csv_file), start=1):
        if not row or all(not value.strip() for value in row):
            continue
        if row_number == 1 and row[0].strip().lower() in {
            "algorithm", "algoritmo", "id", "name", "nome", "nome/id"
        }:
            continue

        row += [""] * max(0, 6 - len(row))
        algorithm, category = row[:2]
        description = ",".join(row[2:-3])
        best_case, worst_case, auxiliary_space = row[-3:]
        for value in (algorithm, category, description, best_case, worst_case, auxiliary_space):
            sys.stdout.buffer.write(value.encode("utf-8") + b"\0")
PY

generated=0
missing=0
algorithm_count=0
declare -A seen_algorithms=()
algorithm_ids=()
declare -A categories=()
declare -A descriptions=()
declare -A best_cases=()
declare -A worst_cases=()
declare -A auxiliary_spaces=()
declare -A implemented_languages=()

while IFS= read -r -d '' algorithm; do
	IFS= read -r -d '' category
	IFS= read -r -d '' description
	IFS= read -r -d '' best_case
	IFS= read -r -d '' worst_case
	IFS= read -r -d '' auxiliary_space

	if [[ ! "$algorithm" =~ ^[[:alnum:]]+([-_][[:alnum:]]+)*$ ]]; then
		printf 'Invalid algorithm name in %s: %s\n' "$algorithms_file" "$algorithm" >&2
		exit 1
	fi

	if [[ -n "${seen_algorithms[$algorithm]:-}" ]]; then
		printf 'Duplicate algorithm in %s: %s\n' "$algorithms_file" "$algorithm" >&2
		exit 1
	fi
	seen_algorithms["$algorithm"]=1
	algorithm_ids+=("$algorithm")
	categories["$algorithm"]="$category"
	descriptions["$algorithm"]="$description"
	best_cases["$algorithm"]="$best_case"
	worst_cases["$algorithm"]="$worst_case"
	auxiliary_spaces["$algorithm"]="$auxiliary_space"
	((algorithm_count += 1))
	algorithm_title="$(to_title_case "$algorithm")"
	output_dir="$output_root/$algorithm"
	output_file="$output_dir/README.md"
	mkdir -p "$output_dir"

	{
		printf '# %s\n\n' "$(to_readme_title "$algorithm")"
		if [[ -n "$description" ]]; then
			printf '%s\n\n' "$description"
		fi

		for language in "${languages[@]}"; do
			language_dir="$source_root/$language"
			extension="${extensions[$language]:-$language}"
			language_name="${language_names[$language]:-$(to_title_case "$language")}"
			filename="$algorithm.$extension"
			mapfile -d '' -t sources < <(find_sources "$language_dir" "$filename")

			if (( ${#sources[@]} == 0 )) && [[ "$language" == "python" ]]; then
				filename="${algorithm//-/_}.$extension"
				mapfile -d '' -t sources < <(find_sources "$language_dir" "$filename")
			fi

			if (( ${#sources[@]} == 0 )) && [[ "$language" == "csharp" || "$language" == "java" ]]; then
				filename="$(to_title_case "$algorithm" | tr -d ' ').$extension"
				mapfile -d '' -t sources < <(find_sources "$language_dir" "$filename")
			fi

			if (( ${#sources[@]} == 0 )) && [[ -z "${extensions[$language]:-}" ]]; then
				mapfile -d '' -t sources < <(find_sources_by_stem "$language_dir" "$algorithm")
				if (( ${#sources[@]} > 0 )); then
					source_filename="${sources[0]##*/}"
					extension="${source_filename##*.}"
				fi
			fi

			printf '# %s - %s\n\n' "$algorithm_title" "$language_name"
			if (( ${#sources[@]} > 0 )); then
				implemented_languages["$algorithm|$language"]=1
				if (( ${#sources[@]} > 1 )); then
					printf 'Multiple sources found for %s/%s; using %s\n' \
						"$language" "$algorithm" "${sources[0]}" >&2
				fi
				printf '```%s\n' "$extension"
				cat -- "${sources[0]}"
				printf '\n```\n\n'
			else
				printf 'Implementation not available.\n\n'
				((missing += 1))
			fi
		done
	} > "$output_file"

	for language in "${languages[@]}"; do
		rm -f -- "$output_dir/$language.md"
	done
	printf 'Generated %s\n' "$output_file"
	((generated += 1))
done < "$csv_data"

if (( algorithm_count == 0 )); then
	printf 'No algorithms listed in %s\n' "$algorithms_file" >&2
	exit 1
fi

{
	printf '# Algorithms\n\n'
	printf '| Algorithm | Category | Description | Languages | Best-case Time | Worst-case Time | Auxiliary Space |\n'
	printf '|---|---|---|---|---|---|---|\n'

	for algorithm in "${algorithm_ids[@]}"; do
		languages_cell=""
		for language in "${languages[@]}"; do
			if [[ -n "${implemented_languages["$algorithm|$language"]:-}" ]]; then
				if [[ -n "$languages_cell" ]]; then
					languages_cell+=", "
				fi
				languages_cell+="${language_names[$language]:-$(to_title_case "$language")} ✅"
			fi
		done

		printf '| [%s](%s/README.md) | %s | %s | %s | %s | %s | %s |\n' \
			"$(to_title_case "$algorithm")" \
			"$algorithm" \
			"$(markdown_cell "${categories[$algorithm]}")" \
			"$(markdown_cell "${descriptions[$algorithm]}")" \
			"$languages_cell" \
			"$(markdown_cell "${best_cases[$algorithm]}")" \
			"$(markdown_cell "${worst_cases[$algorithm]}")" \
			"$(markdown_cell "${auxiliary_spaces[$algorithm]}")"
	done
} > "$readme_file"

printf 'Generated %s\n' "$readme_file"
printf 'Generated %d algorithm README(s); %d implementation(s) missing.\n' "$generated" "$missing"

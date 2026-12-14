#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "$script_dir/.." && pwd)"
source_root="$project_root/src"
output_root="$project_root/algorithms"
algorithms_file="$output_root/algorithms.txt"
readme_file="$output_root/README.md"
languages=(php javascript typescript python csharp)
language_headers=("PHP 8.6.0" "JavaScript (Node 26.0.0)" "TypeScript 5.9.3" "Python 3.15.0" "C# (.NET 10.0.100)")

declare -A extensions=(
	[php]="php"
	[javascript]="js"
	[typescript]="ts"
	[python]="py"
	[csharp]="cs"
)

declare -A language_names=(
	[php]="PHP"
	[javascript]="JavaScript"
	[typescript]="TypeScript"
	[python]="Python"
	[csharp]="C#"
)

if [[ ! -f "$algorithms_file" ]]; then
	printf 'Algorithm list not found: %s\n' "$algorithms_file" >&2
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

generated=0
missing=0
algorithm_count=0
declare -A seen_algorithms=()
declare -A implementations=()
algorithm_names=()

while IFS= read -r line || [[ -n "$line" ]]; do
	algorithm="${line#"${line%%[![:space:]]*}"}"
	algorithm="${algorithm%"${algorithm##*[![:space:]]}"}"
	[[ -z "$algorithm" || "$algorithm" == \#* ]] && continue

	if [[ ! "$algorithm" =~ ^[[:alnum:]]+([-_][[:alnum:]]+)*$ ]]; then
		printf 'Invalid algorithm name in %s: %s\n' "$algorithms_file" "$algorithm" >&2
		exit 1
	fi

	if [[ -n "${seen_algorithms[$algorithm]:-}" ]]; then
		printf 'Duplicate algorithm in %s: %s\n' "$algorithms_file" "$algorithm" >&2
		exit 1
	fi
	seen_algorithms["$algorithm"]=1
	algorithm_names+=("$algorithm")
	((algorithm_count += 1))
	algorithm_title="$(to_title_case "$algorithm")"

	for language in "${languages[@]}"; do
		language_dir="$source_root/$language"

		extension="${extensions[$language]}"
		filename="$algorithm.$extension"
		mapfile -d '' -t sources < <(find_sources "$language_dir" "$filename")

		if (( ${#sources[@]} == 0 )) && [[ "$language" == "python" ]]; then
			filename="${algorithm//-/_}.$extension"
			mapfile -d '' -t sources < <(find_sources "$language_dir" "$filename")
		fi

		if (( ${#sources[@]} == 0 )) && [[ "$language" == "csharp" ]]; then
			filename="$(to_title_case "$algorithm" | tr -d ' ').$extension"
			mapfile -d '' -t sources < <(find_sources "$language_dir" "$filename")
		fi

		output_dir="$output_root/$algorithm"
		output_file="$output_dir/$language.md"
		mkdir -p "$output_dir"
		{
			printf '# %s - %s\n\n' "$algorithm_title" "${language_names[$language]}"
			if (( ${#sources[@]} > 0 )); then
				if (( ${#sources[@]} > 1 )); then
					printf 'Multiple sources found for %s/%s; using %s\n' \
						"$language" "$algorithm" "${sources[0]}" >&2
				fi
				printf '```%s\n' "$extension"
				cat -- "${sources[0]}"
				printf '\n```\n'
			else
				printf 'Implementation not available.\n'
				((missing += 1))
			fi
		} > "$output_file"

		if (( ${#sources[@]} > 0 )); then
			implementations["$algorithm|$language"]="$algorithm/$language.md"
			printf 'Generated %s from %s\n' "$output_file" "${sources[0]}"
		else
			printf 'Generated %s without an implementation\n' "$output_file"
		fi
		((generated += 1))
	done
done < "$algorithms_file"

if (( algorithm_count == 0 )); then
	printf 'No algorithms listed in %s\n' "$algorithms_file" >&2
	exit 1
fi

{
	printf '# Implementations\n\n'
	printf '| Algorithm |'
	for header in "${language_headers[@]}"; do
		printf ' %s |' "$header"
	done
	printf '\n|'
	for _ in Algorithm "${language_headers[@]}"; do
		printf '%s|' '---'
	done
	printf '\n'

	for algorithm in "${algorithm_names[@]}"; do
		printf '| %s |' "$(to_title_case "$algorithm")"
		for language in "${languages[@]}"; do
			if [[ -n "${implementations["$algorithm|$language"]:-}" ]]; then
				printf ' [✅](%s) |' "${implementations["$algorithm|$language"]}"
			else
				printf ' |'
			fi
		done
		printf '\n'
	done
} > "$readme_file"

printf 'Generated %s\n' "$readme_file"
printf 'Generated %d markdown files; %d implementation(s) missing.\n' "$generated" "$missing"

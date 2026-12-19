#!/usr/bin/env bash
# 허락받은 프로젝트 폴더 하나에서만 지난 대화를 찾는다.
#
# search-sessions의 --project는 맞는 폴더가 없으면 --deep에서 모든 대화를 검색한다.
# 그래서 허락받은 폴더만 들어 있는 임시 HOME을 만들어 그 안에서 실행한다.
#
# 사용: search-sessions-scoped.sh <~/.claude/projects 아래의 폴더 이름> <검색어> [--deep] [--since 날짜] ...
set -euo pipefail

if [ $# -lt 2 ]; then
  echo "사용: $0 <프로젝트 폴더 이름> <검색어> [search-sessions 옵션]" >&2
  exit 2
fi

folder=$1
shift
bin=${SEARCH_SESSIONS_BIN:-search-sessions}

case "$folder" in
  ""|.|..|*/*) echo "폴더 이름 하나만 적는다: $folder" >&2; exit 2 ;;
esac
for arg in "$@"; do
  case "$arg" in
    --project|--project=*|--openclaw|--obsidian|--obsidian=*)
      echo "범위를 바꾸는 옵션은 쓸 수 없다: $arg" >&2; exit 2 ;;
  esac
done

source_dir="$HOME/.claude/projects/$folder"
[ -d "$source_dir" ] || { echo "폴더가 없다: $source_dir" >&2; exit 1; }
bin=$(command -v "$bin") || { echo "search-sessions가 설치되어 있지 않다" >&2; exit 127; }

scoped_home=$(mktemp -d)
# 링크와 빈 폴더만 지운다. 원본 대화는 건드리지 않는다.
trap 'rm -f "$scoped_home/.claude/projects/allowed"; rmdir "$scoped_home/.claude/projects" "$scoped_home/.claude" "$scoped_home" 2>/dev/null || true' EXIT
mkdir -p "$scoped_home/.claude/projects"
ln -s "$source_dir" "$scoped_home/.claude/projects/allowed"

# 전체 검색은 링크를 따라가도록 폴더를 짚어 준다. 색인 검색은 이미 한 폴더만 본다.
scope=()
for arg in "$@"; do
  [ "$arg" = "--deep" ] && scope=(--project allowed)
done
HOME="$scoped_home" "$bin" "$@" ${scope[@]+"${scope[@]}"}

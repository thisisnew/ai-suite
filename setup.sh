#!/bin/bash

# ============================================
# Inbound AI Suite - 하위 프로젝트 링크 설정
# ============================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECTS_DIR="$SCRIPT_DIR/projects"
CONFIG_FILE="$SCRIPT_DIR/.project-config"

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo ""
echo -e "${BLUE}============================================${NC}"
echo -e "${BLUE}  Inbound AI Suite - 프로젝트 링크 설정${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""

# projects 폴더 확인/생성
if [ ! -d "$PROJECTS_DIR" ]; then
    mkdir -p "$PROJECTS_DIR"
    echo -e "${GREEN}[OK] projects 폴더 생성됨${NC}"
fi

# 현재 링크된 프로젝트 표시
show_linked_projects() {
    echo ""
    echo -e "${YELLOW}[현재 링크된 프로젝트]${NC}"
    local count=0
    for link in "$PROJECTS_DIR"/*; do
        if [ -L "$link" ]; then
            local target=$(readlink "$link")
            local name=$(basename "$link")
            echo "  - $name -> $target"
            ((count++))
        fi
    done
    if [ $count -eq 0 ]; then
        echo "  (없음)"
    fi
    echo ""
}

# 입력값 정리 함수
clean_input() {
    LC_ALL=C echo "$1" | LC_ALL=C sed 's/[^a-zA-Z0-9/_.-]//g'
}

clean_input_path() {
    LC_ALL=C echo "$1" | LC_ALL=C sed 's/^[[:space:]]*//;s/[[:space:]]*$//;s/\r//g'
}

# 프로젝트 링크 추가
add_project_link() {
    echo -e "${YELLOW}프로젝트 경로를 입력하세요:${NC}"
    read -r project_path
    project_path=$(clean_input_path "$project_path")

    # 경로 확장 (~ 처리)
    project_path="${project_path/#\~/$HOME}"

    # 경로 존재 확인
    if [ ! -d "$project_path" ]; then
        echo -e "${RED}[ERROR] 경로가 존재하지 않습니다: $project_path${NC}"
        return 1
    fi

    # 프로젝트 이름 추출 (폴더명)
    local project_name=$(basename "$project_path")

    echo -e "${YELLOW}프로젝트 이름 (기본값: $project_name):${NC}"
    read -r custom_name
    custom_name=$(clean_input "$custom_name")

    if [ -n "$custom_name" ]; then
        project_name="$custom_name"
    fi

    # 이미 존재하는 링크 확인
    if [ -L "$PROJECTS_DIR/$project_name" ]; then
        echo -e "${YELLOW}[WARN] '$project_name' 링크가 이미 존재합니다. 덮어쓰시겠습니까? (y/n)${NC}"
        read -r overwrite
        overwrite=$(clean_input "$overwrite")
        if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
            echo -e "${YELLOW}[SKIP] 링크 생성 취소됨${NC}"
            return 0
        fi
        rm "$PROJECTS_DIR/$project_name"
    fi

    # 심볼릭 링크 생성
    ln -s "$project_path" "$PROJECTS_DIR/$project_name"

    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[OK] 링크 생성됨: $project_name -> $project_path${NC}"

        # 설정 파일에 저장
        echo "$project_name|$project_path" >> "$CONFIG_FILE"
    else
        echo -e "${RED}[ERROR] 링크 생성 실패${NC}"
        return 1
    fi
}

# 프로젝트 링크 삭제
remove_project_link() {
    echo -e "${YELLOW}삭제할 프로젝트 이름을 입력하세요:${NC}"
    read -r project_name
    project_name=$(clean_input "$project_name")

    if [ -L "$PROJECTS_DIR/$project_name" ]; then
        rm "$PROJECTS_DIR/$project_name"
        echo -e "${GREEN}[OK] 링크 삭제됨: $project_name${NC}"

        # 설정 파일에서도 삭제
        if [ -f "$CONFIG_FILE" ]; then
            grep -v "^$project_name|" "$CONFIG_FILE" > "$CONFIG_FILE.tmp"
            mv "$CONFIG_FILE.tmp" "$CONFIG_FILE"
        fi
    else
        echo -e "${RED}[ERROR] 링크를 찾을 수 없습니다: $project_name${NC}"
    fi
}

# 메인 루프
while true; do
    show_linked_projects

    echo -e "${BLUE}무엇을 하시겠습니까?${NC}"
    echo "  1) 하위 프로젝트 추가"
    echo "  2) 하위 프로젝트 삭제"
    echo "  3) 종료"
    echo ""
    echo -n "선택 (1/2/3): "
    read -r choice
    choice=$(clean_input "$choice")

    case $choice in
        1)
            add_project_link
            ;;
        2)
            remove_project_link
            ;;
        3)
            echo ""
            echo -e "${GREEN}설정이 완료되었습니다.${NC}"
            echo -e "${BLUE}Claude가 projects/ 폴더를 통해 모든 하위 프로젝트에 접근할 수 있습니다.${NC}"
            echo ""
            exit 0
            ;;
        *)
            echo -e "${RED}잘못된 선택입니다.${NC}"
            ;;
    esac
done

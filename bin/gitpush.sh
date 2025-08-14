#!/bin/bash
# gitpush.sh /project

set -e

if [ $# -ne 1 ]; then
    echo "Usage: $0 <directory>"
    exit
fi

DIR=$1  # ~/project
REPO=$2 #ShellScript

source ~/github_token.txt

#0) 필수 패키지 설치 
rpm -q git-core || yum -y -q install git-core

# 1) 레포지토리 생성

# curl -u "$GITUSER:$TOKEN" \
    # https://api.github.com/$USER/repos \
    # -d "{\"name\":\"$REPO\"}" 


# 프로젝트 디렉토리 구성

cat << EOF
#################
# 올리고 싶은 파일 복사
# 제외할 파일 : .gitignore
# 민감한 내용 제외
#################
EOF
echo "아무키 누르기"
read

echo -n "[  INFO  ] 완료가 되엇나요 (y/n):"
read ANSWER

case $ANSWER in
    y) echo "[  OK  ] 다음을 진행합니다." ;;
    *) echo "[  INFO  ] 프로그램을 종료합니다"
        exit 2 ;;
esac

mkdir -p "$DIR" && cd "$DIR"

echo "# $REPO" > $DIR/README.md

#git 폴더 초기화 
git init


#
git config --global user.email "$EMAIL"
git config --global user.name "$GITUSER"
git config --list

#cat ~/.gitconfig

#commit 작업
git add .
git commit -m "COMMIT: $RANDOM"

#branch 작업
git branch -M main
git branch

# git remote add origin https://github.com/$GITUSER/$REPO.git



REMOTE="git@github.com:$GITID/$REPO.git"

if git remote get-url origin >/dev/null 2>&1; then
echo "[  INFO  ] 기존 origin이  존재중. url변경"
git remote set-url origin "$REMOTE"
else
echo "[  INFO  ] origin 이 없음. 새로 추가"
git remote add origin "$REMOTE"
fi

git remote -v

#push 설정

git push -u origin main
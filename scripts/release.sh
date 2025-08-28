#!/bin/bash

# Скрипт для создания релиза InterruptManager
# Использование: ./scripts/release.sh <version>
# Пример: ./scripts/release.sh 1.73

set -e

# Проверяем параметры
if [ "$#" -ne 1 ]; then
    echo "Использование: $0 <version>"
    echo "Пример: $0 1.73"
    exit 1
fi

VERSION=$1
TOC_FILE="InterruptManager/InterruptManager.toc"

echo "🚀 Создание релиза версии $VERSION..."

# Проверяем, что мы находимся в правильной директории
if [ ! -f "$TOC_FILE" ]; then
    echo "❌ Ошибка: TOC файл не найден. Убедитесь, что запускаете скрипт из корня проекта."
    exit 1
fi

# Проверяем, что git репозиторий чистый
if ! git diff-index --quiet HEAD --; then
    echo "❌ Ошибка: У вас есть незакоммиченные изменения. Пожалуйста, сделайте commit или stash."
    exit 1
fi

# Проверяем, что мы на ветке main
current_branch=$(git rev-parse --abbrev-ref HEAD)
if [ "$current_branch" != "main" ] && [ "$current_branch" != "master" ]; then
    echo "⚠️  Предупреждение: Вы не на ветке main/master. Текущая ветка: $current_branch"
    read -p "Продолжить? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Обновляем версию в TOC файле
echo "📝 Обновление версии в TOC файле..."
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s/## Version: .*/## Version: $VERSION/" "$TOC_FILE"
else
    # Linux
    sed -i "s/## Version: .*/## Version: $VERSION/" "$TOC_FILE"
fi

# Проверяем, что версия обновилась
if ! grep -q "## Version: $VERSION" "$TOC_FILE"; then
    echo "❌ Ошибка: Не удалось обновить версию в TOC файле"
    exit 1
fi

echo "✅ Версия в TOC файле обновлена на $VERSION"

# Добавляем изменения в git
git add "$TOC_FILE"

# Создаем commit с новой версией
git commit -m "Bump version to $VERSION"

# Создаем тег
git tag "v$VERSION"

# Предлагаем отправить изменения
echo "📤 Отправка изменений в удаленный репозиторий..."
git push origin HEAD
git push origin "v$VERSION"

echo "🎉 Релиз v$VERSION успешно создан!"
echo ""
echo "Следующие шаги:"
echo "1. Перейдите на https://github.com/yourusername/InterruptManagerTWW/releases"
echo "2. Автоматический релиз должен быть создан GitHub Actions"
echo "3. Проверьте релиз и добавьте дополнительную информацию если нужно"
echo ""
echo "Или используйте GitHub Actions для создания релиза:"
echo "1. Перейдите в раздел Actions"
echo "2. Выберите 'Create Release'"
echo "3. Запустите workflow с версией v$VERSION" 
# Инструкция по настройке GitHub репозитория

Это пошаговая инструкция по настройке вашего GitHub репозитория для публикации аддона InterruptManager с автоматическими релизами.

## 📋 Предварительные требования

- [ ] Аккаунт на GitHub
- [ ] Git установлен на компьютере
- [ ] Все файлы аддона готовы

## 🚀 Пошаговая настройка

### 1. Создание репозитория на GitHub

1. Перейдите на https://github.com
2. Нажмите **"New"** или **"+"** → **"New repository"**
3. Заполните форму:
   - **Repository name**: `InterruptManagerTWW`
   - **Description**: `InterruptManager addon for World of Warcraft - The War Within`
   - ✅ **Public** (рекомендуется для открытого аддона)
   - ✅ **Add a README file** (снимите галочку, у нас уже есть README)
   - **Add .gitignore**: None (у нас уже есть)
   - **Choose a license**: None (у нас уже есть LICENSE)
4. Нажмите **"Create repository"**

### 2. Связывание локального репозитория с GitHub

```bash
# Убедитесь, что находитесь в корневой папке проекта
cd /path/to/InterruptManagerTWW

# Инициализируйте git репозиторий (если еще не сделано)
git init

# Добавьте все файлы
git add .

# Сделайте первый commit
git commit -m "Initial commit: InterruptManager v1.72"

# Добавьте удаленный репозиторий (замените yourusername на ваше имя пользователя)
git remote add origin https://github.com/yourusername/InterruptManagerTWW.git

# Отправьте код на GitHub
git branch -M main
git push -u origin main
```

### 3. Обновление ссылок в файлах

Замените `yourusername` в следующих файлах на ваше реальное имя пользователя GitHub:

**README.md:**
- Строка 21: `https://github.com/yourusername/InterruptManagerTWW/releases`
- Строка 47: `https://github.com/yourusername/InterruptManagerTWW/issues`
- Строка 52: `https://github.com/yourusername/InterruptManagerTWW/issues`

**CONTRIBUTING.md:**
- Строка 8: `https://github.com/yourusername/InterruptManagerTWW/issues`
- Строка 16: `https://github.com/yourusername/InterruptManagerTWW/issues`

**SECURITY.md:**
- Строка 55: `https://github.com/yourusername/InterruptManagerTWW/releases`

### 4. Настройка GitHub Actions

GitHub Actions уже настроены и будут работать автоматически после:

1. **Автоматический релиз при создании тега:**
   ```bash
   git tag v1.73
   git push origin v1.73
   ```

2. **Ручной релиз через веб-интерфейс:**
   - Перейдите в раздел **Actions** вашего репозитория
   - Выберите **"Create Release"**
   - Нажмите **"Run workflow"**
   - Введите версию (например, `v1.73`)
   - Нажмите **"Run workflow"**

### 5. Настройка защиты основной ветки (рекомендуется)

1. Перейдите в **Settings** репозитория
2. Выберите **Branches** в левом меню
3. Нажмите **"Add rule"**
4. Настройте правила:
   - **Branch name pattern**: `main`
   - ✅ **Require pull request reviews before merging**
   - ✅ **Require status checks to pass before merging**
   - ✅ **Require branches to be up to date before merging**
   - ✅ **Include administrators**

### 6. Настройка labels для Issues

Перейдите в **Issues** → **Labels** и создайте следующие метки:

| Название | Цвет | Описание |
|----------|------|----------|
| `bug` | `#d73a4a` | Что-то работает не так |
| `enhancement` | `#a2eeef` | Новая функция или запрос |
| `documentation` | `#0075ca` | Улучшения или дополнения к документации |
| `good first issue` | `#7057ff` | Хорошая задача для новичков |
| `help wanted` | `#008672` | Нужна дополнительная помощь |
| `question` | `#d876e3` | Дополнительная информация запрошена |

### 7. Создание первого релиза

После загрузки кода на GitHub:

```bash
# Создайте тег для текущей версии
git tag v1.72
git push origin v1.72
```

Или используйте веб-интерфейс:
1. Перейдите в **Releases**
2. Нажмите **"Create a new release"**
3. **Tag version**: `v1.72`
4. **Release title**: `InterruptManager v1.72`
5. **Describe this release**: Опишите изменения
6. Нажмите **"Publish release"**

### 8. Настройка уведомлений (опционально)

В **Settings** → **Notifications** настройте:
- ✅ Email notifications для Issues и Pull Requests
- ✅ Web notifications
- Настройте частоту уведомлений по своему усмотрению

## 📦 Использование автоматических релизов

### Способ 1: Через тег (рекомендуется)

```bash
# Обновите версию в TOC файле
vim InterruptManager/InterruptManager.toc

# Обновите CHANGELOG.md
vim CHANGELOG.md

# Сделайте commit
git add .
git commit -m "Release v1.73"

# Создайте тег
git tag v1.73
git push origin main
git push origin v1.73
```

### Способ 2: Через GitHub Actions

1. Перейдите в **Actions**
2. Выберите **"Create Release"**
3. Нажмите **"Run workflow"**
4. Введите версию: `v1.73`
5. Нажмите **"Run workflow"**

### Способ 3: Через скрипт (Linux/macOS)

```bash
./scripts/release.sh 1.73
```

## 🔧 Дополнительные настройки

### Настройка топиков (тем) репозитория

В главной странице репозитория добавьте топики:
- `world-of-warcraft`
- `wow-addon`
- `interrupt-manager`
- `gaming`
- `lua`

### Настройка описания репозитория

Добавьте описание: `InterruptManager - аддон для World of Warcraft, помогающий настроить ротации прерываний в группах и рейдах`

### Настройка веб-сайта

Если у вас есть сайт или документация, добавьте ссылку в поле **Website**.

## ❗ Важные замечания

1. **Замените все вхождения `yourusername`** на ваше реальное имя пользователя GitHub
2. **Проверьте права доступа** к репозиторию
3. **Регулярно обновляйте** CHANGELOG.md
4. **Тестируйте релизы** перед публикацией
5. **Отвечайте на Issues** и Pull Requests

## 🆘 Возможные проблемы

### GitHub Actions не запускаются
- Проверьте, что Actions включены в настройках репозитория
- Убедитесь, что файлы workflow находятся в `.github/workflows/`

### Релиз не создается автоматически
- Проверьте логи в разделе Actions
- Убедитесь, что тег создан правильно (`v1.73`, не `1.73`)

### Ошибки при push
- Проверьте права доступа к репозиторию
- Убедитесь, что используете правильный URL репозитория

## 🎉 Готово!

После выполнения всех шагов ваш аддон будет готов к публикации на GitHub с автоматическими релизами! 
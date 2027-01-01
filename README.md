<h1 align="center">macOS apps for Homebrew</h1>

<p align="center">
  <a href="https://brew.sh">Homebrew</a> tap for <a href="https://ilyabirman.net">Ilya Birman</a>'s macOS apps
</p>

<p align="center">
  <a href="https://github.com/ilyabirman/homebrew-tap/actions/workflows/tests.yml"><img src="https://github.com/ilyabirman/homebrew-tap/actions/workflows/tests.yml/badge.svg" alt="tests"></a>
  <a href="https://github.com/ilyabirman/homebrew-tap/actions/workflows/bump.yml"><img src="https://github.com/ilyabirman/homebrew-tap/actions/workflows/bump.yml/badge.svg" alt="bump"></a>
</p>

<p align="center"><a href="#english">English</a> · <a href="#русский">Русский</a></p>

## English

> [!NOTE]
> Bell and Wake Up Soon are downloaded from the author's website.
> Seret is downloaded from this repository's [releases](https://github.com/ilyabirman/homebrew-tap/releases), which hold unmodified copies of the file from the website.

### Apps

| | App | Install |
| :---: | --- | --- |
| <img src="assets/bell.png" width="64" alt="Bell icon"> | [Bell](https://ilyabirman.net/bell/)<br>Rings at random times as a cue to pause. Apple Silicon, macOS 14.8 or later. | `brew install --cask ilyabirman/tap/bell` |
| <img src="assets/seret.png" width="64" alt="Seret icon"> | [Seret](https://ilyabirman.net/seret/)<br>Video player. Apple Silicon, macOS 14 or later. | `brew install --cask ilyabirman/tap/seret` |
| <img src="assets/wake-up-soon.png" width="64" alt="Wake Up Soon icon"> | [Wake Up Soon](https://ilyabirman.net/wake-up-soon/)<br>Shows in the menu bar how much time is left to sleep. macOS 13.3 or later. | `brew install --cask ilyabirman/tap/wake-up-soon` |

### Install

```sh
brew install --cask ilyabirman/tap/seret
```

This command adds the tap and trusts only the `seret` cask.
See [Tap Trust](https://docs.brew.sh/Tap-Trust) for how Homebrew trusts third-party taps.

### Update

```sh
brew upgrade
```

Every six hours, a GitHub Actions workflow checks the author's website.
It updates a recipe when it finds a new version.
It also updates the recipe when the author uploads a new build under the same file name.

### Gatekeeper

The author does not notarize Bell with Apple, so Gatekeeper blocks it and macOS reports that the app is damaged.
The author's website tells you to clear the quarantine flag by hand.
This tap runs the same command after it installs the app:

```sh
xattr -dr com.apple.quarantine /Applications/Bell.app
```

Install from this tap only if you trust the author as much as you would when you download the app from the website.

### Uninstall

```sh
brew uninstall --cask seret         # remove the app
brew uninstall --cask --zap seret   # also remove its settings
```

### License

The recipes and scripts are under the [BSD 2-Clause License](LICENSE).
The app icons in `assets/` and the files in the releases belong to the apps' authors.

## Русский

> [!NOTE]
> Вейкапсун и Колокол скачиваются с сайта автора.
> Серет скачивается из [релизов](https://github.com/ilyabirman/homebrew-tap/releases) этого репозитория: там лежат неизменённые копии файла с сайта.

### Приложения

| | Приложение | Установка |
| :---: | --- | --- |
| <img src="assets/wake-up-soon.png" width="64" alt="Иконка Вейкапсуна"> | [Вейкапсун](https://ilyabirman.ru/wake-up-soon/)<br>Показывает в строке меню, сколько осталось спать. macOS 13.3 и новее. | `brew install --cask ilyabirman/tap/wake-up-soon` |
| <img src="assets/bell.png" width="64" alt="Иконка Колокола"> | [Колокол](https://ilyabirman.ru/bell/)<br>Звонит в случайные моменты, чтобы напомнить остановиться. Apple Silicon, macOS 14.8 и новее. | `brew install --cask ilyabirman/tap/bell` |
| <img src="assets/seret.png" width="64" alt="Иконка Серета"> | [Серет](https://ilyabirman.ru/seret/)<br>Видеоплеер. Apple Silicon, macOS 14 и новее. | `brew install --cask ilyabirman/tap/seret` |

### Установка

```sh
brew install --cask ilyabirman/tap/seret
```

Команда подключает tap и доверяет только cask'у `seret`.
Как Homebrew доверяет сторонним tap'ам, описано в [Tap Trust](https://docs.brew.sh/Tap-Trust).

### Обновление

```sh
brew upgrade
```

Раз в шесть часов GitHub Actions проверяет сайт автора.
Если там вышла новая версия, рецепт обновляется.
Рецепт обновляется и тогда, когда автор выкладывает новую сборку под тем же именем файла.

### Gatekeeper

Автор не нотаризует Колокол в Apple, поэтому Gatekeeper его блокирует, и macOS пишет, что приложение повреждено.
На сайте автора предлагают снять флаг карантина вручную.
Tap выполняет ту же команду сразу после установки:

```sh
xattr -dr com.apple.quarantine /Applications/Bell.app
```

Ставьте из этого tap'а, только если доверяете автору так же, как при скачивании с сайта.

### Удаление

```sh
brew uninstall --cask seret         # удалить приложение
brew uninstall --cask --zap seret   # удалить вместе с настройками
```

### Лицензия

Рецепты и скрипты распространяются по [лицензии BSD 2-Clause](LICENSE).
Иконки приложений в `assets/` и файлы в релизах принадлежат авторам приложений.

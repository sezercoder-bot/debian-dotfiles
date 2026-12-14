# Debian Dotfiles · Titanium

[MIT License](LICENSE) · Türkçe / English

Hyprland 0.55.2 Lua yapılandırması için isteğe bağlı altın renkli kenarlıklar, Türkçe klavye ve Kitty teması. Klasörleri kopyalamadan önce mevcut kısayollarını kontrol et.

Optional Hyprland 0.55.2 Lua fragment with gold accents, Turkish keyboard layout and a Kitty theme. Preview Kitty independently. The check prints missing commands and exits with 1 if any are absent.

```sh
bash check.sh
kitty --config ./kitty/titanium.conf
```

`hypr/titanium.lua` dosyasını `~/.config/hypr/titanium.lua` yoluna kopyala ve mevcut Lua yapılandırmana aşağıdaki satırı ekle. Geri dönmek için eklediğin satırı kaldır.

Copy the fragment to `~/.config/hypr/titanium.lua` and add this line to your existing Lua configuration. Remove that line to undo. Change `kb_layout` if you prefer another keyboard layout.

```lua
dofile(os.getenv("HOME") .. "/.config/hypr/titanium.lua")
```

| Tuş / Key | Uygulama / App |
| --- | --- |
| Super + Shift + Enter | Kitty |
| Super + Shift + E | Dolphin |

[Hyprland 0.55.2 example](https://github.com/hyprwm/Hyprland/blob/v0.55.2/example/hyprland.lua)

## Testler / Tests

```sh
bash test-check.sh
```

## Tema önizlemesi / Theme preview

~~~sh
lua5.4 preview.lua tr compact
lua5.4 preview.lua us spacious > titanium-preview.lua
bash test-preview.sh
~~~

Normal, compact veya spacious düzenini seç. Çıktıyı gözden geçir. Mevcut masaüstü ayarları otomatik olarak değişmez.

The Lua generator prints a fragment for inspection. Use a supported two-letter keyboard layout. Compact uses 2/4 px gaps, normal 5/10 and spacious 8/16. Keep your original configuration and try the generated file separately.

## Renk kartı / Contrast preview

~~~sh
node palette.mjs kitty/titanium.conf > preview.html
node --test palette.test.mjs
~~~

Node.js 20+ ile HTML dosyasını üretip tarayıcıda aç. Kitty ayarların değişmez. Seçim, terminal ve sekme çiftleriyle 16 ANSI rengi görüntülenir.

Reads literal six-digit hex settings from one file without executing includes. Exit 3 flags a foreground/background pair below the project's 4.5 contrast target. Exit 1 means a required color is missing or unreadable. The HTML is still written for a low-contrast palette.

#let default_lang = sys.inputs.at("default-lang", default: "en")
#let lang = sys.inputs.at("lang", default: default_lang)
#let goal = sys.inputs.at("goal", default: "publish")
#let languages = (
  "en": [English],
  "de": [German],
  "ja": [Japanese],
  "ru": [Russian],
  "uk": [Ukrainian],
  "zh": [Chinese]
)
#let tgt = sys.inputs.at("target", default: "html")
#let whole = int(tgt == "pdf")

// str: use in code blocks
#let todos = {
  (
    en: "untranslated",
    de: "unübersetzt",
    ja: "未翻訳",
    ru: "не переведено",
    uk: "не перекладено",
    zh: "未翻译",
  ).at(lang)
}
// content: use in other places
#let todo = text(
  fill: red,
  todos
)
// str: use in code blocks
#let todoupds(l) = {
  (
    en: "translation is outdated",
    de: "die Übersetzung ist veraltet",
    ja: "翻訳が古くなっています",
    ru: "перевод устарел",
    uk: "переклад застарів",
    zh: "翻译已过时",
  ).at(lang)
} // content: use in other places
#let todoupd(l) = text(
  fill: orange,
  todoupds(l)
)

// content: use in other places
#let tr(default: todo, ..dict) = {
  let dict = dict.named()
  if true {
    for l in dict.keys() {
      assert(l in languages, message: "Language `"+l+"` is not supported yet")
    }
  }
  dict.at(
    lang,
    default: if default != todo and default != todos { default }
    else if goal == "publish" { dict.at(default_lang) }
    else { default }
  )
}

// str: use in code blocks
#let ts = tr.with(default: todos)

#import "mdbook/lib.typ" as typbook

#let h1(it) = {
  if type(it) == dictionary {
    it = tr(..it)
  }
  typbook.h1(it, tgt: tgt)
}

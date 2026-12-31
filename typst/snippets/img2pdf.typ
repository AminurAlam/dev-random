// typst c --input img=file.jpg img2pdf.typ

#{
  set page(margin: 0pt, height: auto)
  if sys.inputs.at("img", default: false) {
    image(sys.inputs.img)
  }
}

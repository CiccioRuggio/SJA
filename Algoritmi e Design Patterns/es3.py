from abc import ABC, abstractmethod
from html import escape

# RISPOSTA 1: 4 parti facoltative -> 2^4 = 16 combinazioni per formato.
# 16 x 2 formati (testo, HTML) = 32 sottoclassi di Message. Il Builder le evita.


# ---------- PRODUCT: due tipi distinti, nessun supertipo comune ----------
class PlainMessage:
    def __init__(self, p): self.p = p

    def render(self):
        p = self.p
        out = [f"A: {p['to']}"]
        for k, label in [("subject", "Oggetto"), ("priority", "Priorità"), ("send_at", "Invio")]:
            if k in p: out.append(f"{label}: {p[k]}")
        out += ["", p["text"]]
        if "attachment" in p: out.append(f"[Allegato: {p['attachment']}]")
        return "\n".join(out)


class HtmlMessage:
    def __init__(self, p): self.p = p

    def render(self):
        p = {k: escape(str(v)) for k, v in self.p.items()}
        h = [f"<p><b>A:</b> {p['to']}</p>"]
        if "subject" in p: h.insert(0, f"<h1>{p['subject']}</h1>")
        if "priority" in p: h.append(f"<p>Priorità: {p['priority']}</p>")
        if "send_at" in p: h.append(f"<p>Invio: {p['send_at']}</p>")
        h.append(f"<p>{p['text']}</p>")
        if "attachment" in p: h.append(f"<a href='{p['attachment']}'>Allegato</a>")
        return "<html><body>" + "".join(h) + "</body></html>"


# ---------- BUILDER: un passo per parte ----------
class MessageBuilder(ABC):
    def __init__(self): self._p = {}
    def set_recipient(self, v): self._p["to"] = v          # obbligatorio
    def set_text(self, v): self._p["text"] = v             # obbligatorio
    def set_subject(self, v): self._p["subject"] = v       # facoltativo
    def set_attachment(self, v): self._p["attachment"] = v # facoltativo
    def set_priority(self, v): self._p["priority"] = v     # facoltativo
    def set_send_time(self, v): self._p["send_at"] = v     # facoltativo

    def _take(self):  # valida i campi obbligatori e azzera il builder
        if "to" not in self._p or "text" not in self._p:
            raise ValueError("destinatario e testo sono obbligatori")
        p, self._p = self._p, {}
        return p

    @abstractmethod
    def get_result(self): ...  # nell'interfaccia non c'è tipo di ritorno comune


# ---------- CONCRETE BUILDER: ognuno produce il proprio Product ----------
class PlainBuilder(MessageBuilder):
    def get_result(self): return PlainMessage(self._take())


class HtmlBuilder(MessageBuilder):
    def get_result(self): return HtmlMessage(self._take())


# ---------- DIRECTOR: conosce solo MessageBuilder ----------
class Director:
    def build_urgent(self, b, to, text):
        b.set_recipient(to); b.set_text(text); b.set_priority("ALTA")


# ---------- CLIENT ----------
# RISPOSTA 3: il Client chiama get_result() sul Concrete Builder, non sul Director:
# il Director vede solo l'interfaccia, e il tipo del Product dipende dal builder scelto.
if __name__ == "__main__":
    d = Director()
    for builder in (PlainBuilder(), HtmlBuilder()):
        d.build_urgent(builder, "mario@example.com", "Il server è giù.")
        print(builder.get_result().render(), "\n")
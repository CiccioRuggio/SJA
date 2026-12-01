from abc import ABC, abstractmethod


class ReportSubscriber(ABC):  # interfaccia Subscriber
    @abstractmethod
    def update(self, report): ...


class ReportGenerator:  # PUBLISHER
    def __init__(self):
        self._subscribers = []

    def subscribe(self, subscriber):
        if subscriber not in self._subscribers:  # niente doppie iscrizioni
            self._subscribers.append(subscriber)

    def unsubscribe(self, subscriber):
        if subscriber in self._subscribers:
            self._subscribers.remove(subscriber)

    def generate(self, data):
        report = f"Rapporto: {data}"
        # list(...) = copia: un subscriber può disiscriversi durante update()
        for subscriber in list(self._subscribers):
            subscriber.update(report)


class ArchiveSubscriber(ReportSubscriber):  # come da slide
    def __init__(self):
        self.archive = []

    def update(self, report):
        self.archive.append(report)


class PrintSubscriber(ReportSubscriber):  # aggiunto da me, per mostrare il disaccoppiamento
    def update(self, report):
        print("Ricevuto:", report)


if __name__ == "__main__":
    generator = ReportGenerator()
    archive = ArchiveSubscriber()
    printer = PrintSubscriber()

    generator.subscribe(archive)
    generator.subscribe(printer)
    generator.generate("vendite")      # lo ricevono entrambi

    generator.unsubscribe(printer)
    generator.generate("paghe")        # lo riceve solo l'archivio

    print("Archivio:", archive.archive)
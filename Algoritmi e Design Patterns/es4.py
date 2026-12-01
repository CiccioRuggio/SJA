from abc import ABC, abstractmethod

# RISPOSTA 1
#   Service Interface -> Archive        (contratto: read(name))
#   Service           -> ArchiveReader  (l'archivio vero)
#   Proxy             -> ArchiveProxy   (stessa interfaccia, controlla il ruolo)
#   Client            -> client()       (conosce solo Archive)


class Archive(ABC):  # SERVICE INTERFACE
    @abstractmethod
    def read(self, name): ...


class ArchiveReader(Archive):  # SERVICE
    def __init__(self):
        self._reports = {"vendite": "Vendite Q3: +12%"}

    def read(self, name):
        return self._reports[name]


class User:
    def __init__(self, name, role):
        self.name, self.role = name, role


class Session:  # contiene l'utente corrente (login/logout lo cambiano)
    user = None


# RISPOSTA 2: read(name) non può ricevere l'utente (la firma è fissa),
# quindi il proxy lo legge dalla sessione, passata nel costruttore.
class ArchiveProxy(Archive):  # PROXY
    def __init__(self, service, session):
        self._service, self._session = service, session

    def read(self, name):
        user = self._session.user
        if user is None or user.role != "admin":  # nega per default
            raise PermissionError("accesso negato: serve il ruolo admin")
        return self._service.read(name)  # solo ora si passa al servizio


# RISPOSTA 3: il Client non cambia nel modo di chiamare read(): usa sempre Archive.
# Cambiano solo due cose: riceve il proxy invece del servizio, e deve gestire PermissionError.
def client(archive: Archive, name):
    try:
        print(archive.read(name))
    except PermissionError as e:
        print("Negato:", e)


if __name__ == "__main__":
    session = Session()
    archive = ArchiveProxy(ArchiveReader(), session)

    client(archive, "vendite")                      # nessun utente -> negato
    session.user = User("marco", "guest")
    client(archive, "vendite")                      # guest -> negato
    session.user = User("anna", "admin")
    client(archive, "vendite")                      # admin -> contenuto
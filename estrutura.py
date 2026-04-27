import os

IGNORAR_PASTAS = {
    "venv", ".venv", "__pycache__", ".git", "node_modules"
}

IGNORAR_EXTENSOES = {
    ".pyc", ".log", ".tmp"
}

def listar_estrutura(pasta, nivel=0):
    try:
        itens = sorted(os.listdir(pasta))
    except PermissionError:
        return

    for item in itens:
        if item.startswith("."):
            continue

        caminho = os.path.join(pasta, item)
        if os.path.isdir(caminho) and item in IGNORAR_PASTAS:
            continue

        if os.path.isfile(caminho):
            _, ext = os.path.splitext(item)
            if ext in IGNORAR_EXTENSOES:
                continue

        print("  " * nivel + f"- {item}")

        if os.path.isdir(caminho):
            listar_estrutura(caminho, nivel + 3)

listar_estrutura(r"C:\Users\Aluno\OneDrive\Documentos\PROJETOS\sql")
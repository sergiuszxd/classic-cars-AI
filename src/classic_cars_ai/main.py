import sys
from pathlib import Path
from classic_cars_ai.engine import ExpertEngine
from classic_cars_ai.resources import ResourceManager
from classic_cars_ai.gui import ExpertGui


def get_base_dir() -> Path:
    if getattr(sys, "frozen", False):
        return Path(sys.executable).resolve().parent
    return Path(__file__).resolve().parent.parent.parent


def main() -> None:
    base_dir = get_base_dir()
    kb_dir = base_dir / "knowledge_base"
    resources_dir = base_dir / "resources"

    resources = ResourceManager(resources_dir=resources_dir, lang="pl")
    engine = ExpertEngine(kb_dir=kb_dir)
    app = ExpertGui(engine=engine, resources=resources)

    app.root.mainloop()


if __name__ == "__main__":
    main()
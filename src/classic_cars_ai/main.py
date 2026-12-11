from pathlib import Path
from classic_cars_ai.engine import ExpertEngine
from classic_cars_ai.resources import ResourceManager
from classic_cars_ai.gui import ExpertGui

def main() -> None:
    project_root = Path(__file__).resolve().parent.parent.parent

    kb_dir = project_root / "knowledge_base"
    resources_dir = project_root / "resources"

    engine = ExpertEngine(kb_dir = kb_dir)
    resources = ResourceManager(res_dir = resources_dir, lang = "pl")
    app = ExpertGui(engine = engine, resources = resources)

    app.root.mainloop()

if __name__ == "__main__":
    main()

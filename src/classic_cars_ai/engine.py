from pathlib import Path
from typing import Literal
import clips

EngineStatus = Literal["QUESTION", "CONCLUSION", "EMPTY"]

class ExpertEngine:
    def __init__(self, kb_dir: Path) -> None:
        self.kb_dir = kb_dir
        self.env = clips.Environment()
        self.reset()

    def reset(self) -> None:
        self.env.clear()

        templates_path = self.kb_dir / "templates.clp"
        if not templates_path.exists():
            raise FileNotFoundError(f"Brak pliku szablonów: {templates_path}")

        self.env.load(str(templates_path))

        for clp_file in sorted(self.kb_dir.glob("*.clp")):
            if clp_file.name != "templates.clp":
                self.env.load(str(clp_file))

        self.env.reset()
        self.env.run()

    def get_state(self) -> tuple[EngineStatus, str | None]:
        for fact in self.env.facts():
            if fact.template.name == "konkluzja":
                return ("CONCLUSION", str(fact["model"]))

        for fact in self.env.facts():
            if fact.template.name == "pytanie":
                return ("QUESTION", str(fact["id"]))

        return ("EMPTY", None)
    
    def submit_answer(self, question_id: str, selected_options: list[str]) -> None:
        facts_to_retrac = [
            fact for fact in self.env.facts()
            if fact.template.name == "pytanie" and str(fact["id"]) == question_id
        ]

        for fact in facts_to_retrac:
            fact.retract()

        cecha_template = self.env.find_template("cecha")
        for option_symbol in selected_options:
            cecha_template.assert_fact(atrybut = clips.Symbol(question_id), wartosc = clips.Symbol(option_symbol))

        self.env.run()
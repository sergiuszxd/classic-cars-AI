import json
from pathlib import Path
from typing import Any

class ResourceManager:
    def __init__(self, resources_dir: Path, lang: str) -> None:
        self.res_path = resources_dir
        self.lan = lang

        self.ui: dict[str, str] = self._load_json(f"ui_{lang}.json")
        self.questions: dict[str, dict[str, Any]] = self._load_json(f"questions_{lang}.json")
        self.cars: dict[str, dict[str, str]] = self._load_json(f"cars_{lang}.json")

    def _load_json(self, filename: str) -> dict[str, Any]:
        file_path = self.res_path / filename
        if not file_path.exists():
            raise FileNotFoundError(f"Brak wymaganego pliku zasobów: {file_path}")

        with file_path.open("r", encoding = "utf-8") as file:
            return json.load(file)

    def get_ui(self, key: str) -> str:
        return self.ui.get(key, f"[{key}]")

    def get_question(self, question_id: str) -> dict[str, Any]:
        if question_id not in self.questions:
            return {
                "text": f"[Brak tłumaczenia dla pytania: {question_id}]",
                "type": "single",
                "options": {},
            }

        return self.questions[question_id]

    def get_car(self, model_id: str) -> dict[str, str]:
        if model_id not in self.cars:
            return {
                "name": model_id,
                "tagline": "",
                "description": f"[Brak opisu dla modelu: {model_id}]",
            }

        return self.cars[model_id]
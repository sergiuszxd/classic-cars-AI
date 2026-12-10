import tkinter as tk
from tkinter import messagebox
from classic_cars_ai.engine import ExpertEngine
from classic_cars_ai.resources import ResourceManager

class ExpertGui:
    def __init__(self, engine: ExpertEngine, resources: ResourceManager) -> None:
        self.engine = engine
        self.resources = resources

        self.root = tk.Tk()
        self.root.title(self.resources.get_ui("window_title"))
        self.root.geometry("650x450")

        self.content_frame = tk.Frame(self.root)
        self.content_frame.pack(fill = "both", expand = True, padx = 20, pady = 20)

        self.action_btn = tk.Button(self.root)
        self.action_btn.pack(pady = (0, 20))

        self.current_question_id: str = ""
        self.current_question_type: str = "single"

        self.single_var: tk.StringVar = tk.StringVar(value = "")
        self.multiple_vars: dict[str, tk.BooleanVar] = {}
        
        self.refresh_view()

    def refresh_view(self) -> None:
        for widget in self.content_frame.winfo_children():
            widget.destroy()

        status, item_id = self.engine.get_state()

        if status == "QUESTION" and item_id is not None:
            self.render_question(item_id)
        elif status == "CONCLUSION" and item_id is not None:
            self.render_conclusion(item_id)
        else:
            error_msg = self.resources.get_ui("error_no_conclusion")
            tk.Label(self.content_frame, text = error_msg, fg = "red", wraplength = 550).pack(pady = 20)
            self.action_btn.config(
                text = self.resources.get_ui("btn_restart"),
                command = self.handle_restart,
            )


    def handle_next(self) -> None:
        if self.current_question_type == "single":
            val = self.single_var.get()
            selected = [] if val == "" else [val]
        else:
            selected = [sym for sym, var in self.multiple_vars.items() if var.get()]

        if not selected:
            messagebox.showwarning("", self.resources.get_ui("validation_empty"))
            return 
        
        self.engine.submit_answer(self.current_question_id, selected)
        self.refresh_view()

    def handle_restart(self) -> None:
        self.engine.reset()
        self.refresh_view()

    def render_question(self, question_id: str) -> None:
        self.current_question_id = question_id
        question_data = self.resources.get_question(question_id)
        self.current_question_type = question_data["type"]

        tk.Label(
            self.content_frame, 
            text = question_data["text"],
            font = ("Arial", 12, "bold"),
            wraplength = 580,
            justify = "left",
        ).pack(anchor = "w", pady = (0, 15))

        self.single_var = tk.StringVar(value = "")
        self.multiple_vars: dict[str, tk.BooleanVar] = {}

        if question_data["type"] == "single":
            for symbol, label_text in question_data["options"].items():
                tk.Radiobutton(
                    self.content_frame,
                    text = label_text,
                    variable = self.single_var,
                    value = symbol,
                    wraplength = 550,
                    justify = "left",
                ).pack(anchor = "w", pady = 4)

        elif question_data["type"] == "multiple":
            for symbol, label_text in question_data["options"].items():
                var = tk.BooleanVar(value = False)
                self.multiple_vars[symbol] = var
                tk.Checkbutton(
                    self.content_frame,
                    text = label_text,
                    variable = var,
                    wraplength = 550,
                    justify = "left",
                ).pack(anchor = "w", pady = 4)

        self.action_btn.config(
            text = self.resources.get_ui("btn_next"),
            command = self.handle_next,
        )

    def render_conclusion(self, model_id: str) -> None:
        car_data = self.resources.get_car(model_id)

        tk.Label(
            self.content_frame,
            text = self.resources.get_ui("header_result"),
            font=("Arial", 11),
            fg = "#555555",
        ).pack(anchor = "w", pady = (0, 8))

        tk.Label(
            self.content_frame,
            text = car_data["name"],
            font=("Arial", 16, "bold"),
            wraplength = 580,
            justify = "left",
        ).pack(anchor = "w", pady = (0, 6))

        tk.Label(
            self.content_frame,
            text = car_data["tagline"],
            font=("Arial", 11, "italic"),
            wraplength = 580,
            justify = "left",
        ).pack(anchor = "w", pady = (0, 12))

        tk.Label(
            self.content_frame,
            text = car_data["description"],
            font=("Arial", 11),
            wraplength = 580,
            justify = "left",
        ).pack(anchor = "w")

        self.action_btn.config(
            text = self.resources.get_ui("btn_restart"),
            command = self.handle_restart,
        )

    
VENV := venv
REQ := requirements.txt
STAMP := $(VENV)/.installed

help:
	@echo "make new_[cv_name]"
	@echo "make rendercv_[cv_name]"

new_%: $(STAMP)
	source $(VENV)/bin/activate && rendercv new $*

edit_%:$(STAMP)
	source $(VENV)/bin/activate && rendercv render $*_CV.yaml --watch

all :$(STAMP)

$(VENV):
	python3 -m venv $(VENV)

$(STAMP): $(VENV)
	source $(VENV)/bin/activate && pip install -r $(REQ)
	touch $(STAMP)

clean:
	rm -rf $(VENV)

fclean: clean

re: fclean all

.PHONY: all clean fclean re

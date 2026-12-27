# make                    your favourites
# make dark-soft-orange   one profile; several: make {light,dark}-hard-{blue,aqua}
# make all                every profile
# make text               what a machine reads

NAME       = Sindbad-the-Sailor-Resume
FAVOURITES = printable light-paper-blue light-soft-red dark-hard-yellow

PAGES      = light-paper light-hard light-medium light-soft dark-hard dark-medium dark-soft
COLOURS    = $(PAGES:=-red) $(PAGES:=-green) $(PAGES:=-yellow) $(PAGES:=-blue) \
             $(PAGES:=-purple) $(PAGES:=-aqua) $(PAGES:=-orange)

OUT        = pdf/$$(git branch --show-current 2>/dev/null || echo main)

favourites: $(FAVOURITES)

# printable goes first and alone, so that a new computer downloads LaTeX only once
all: printable
	@$(MAKE) -sj8 $(COLOURS)

printable $(COLOURS):
	@mkdir -p $(OUT)/$@
	@printf '%s' '\def\profile{$@}\input{resume}' | tectonic -o $(OUT)/$@ - 2>&1 | \
		sed -nE '/^(error|l\.|note: downloading)|not found|internet/p'
	@mv $(OUT)/$@/texput.pdf $(OUT)/$@/$(NAME).pdf 2>/dev/null # fails when there was an error above
	@echo $(OUT)/$@/$(NAME).pdf

text: printable
	@pdftotext $(OUT)/printable/$(NAME).pdf -

clean:
	rm -rf pdf

.PHONY: favourites all text clean printable $(COLOURS)

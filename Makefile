# ========================================
# PROJECT STARTUP TEMPLATE
# ========================================
# A structured template for TRD-driven project planning and execution
# 
# Workflow: TRD (ChatGPT) → Canvas (Context) → Plan (Timeline) → 
#           Backlog (Tasks) → Status (Health) → History (Decisions)
#
# Documentation: See README.md, TEMPLATE_GUIDE.md, WORKFLOW.md
#
# ========================================

PROMPTS_DIR ?= .assistant/prompts
TRD_DIR ?= .assistant/trd

.PHONY: project-start session-start session-end migration print-project print-kickoff print-end print-migration print-trd trd check-planning print-planning planning requirements-review planning-checklist help verify-env print-review review init

# ========================================
# PLANNING PHASE
# ========================================

print-project:
	@echo "=== Project Startup ==="
	@cat $(PROMPTS_DIR)/project_startup.md

project-start: check-planning print-project
	@echo ">>> Review TRD, Canvas, then update plan.md"

print-kickoff:
	@echo "=== Session Kickoff (MCP-aware) ==="
	@cat $(PROMPTS_DIR)/kickoff.md

print-end:
	@echo "=== End Session (MCP-aware) ==="
	@cat $(PROMPTS_DIR)/end_session.md

session-start: print-kickoff
	@echo ">>> Paste above into gpt-5-codex in VS Code."

session-end: print-end
	@echo ">>> Paste above into gpt-5-codex in VS Code."

print-migration:
	@echo "=== Migration ==="
	@cat $(PROMPTS_DIR)/migration.md

migration: print-migration
	@echo ">>> Paste above into gpt-5-codex in VS Code."

# ========================================
# DEVELOPMENT PHASE
# ========================================

session-start: print-kickoff
	@echo ">>> Paste above into gpt-5-codex in VS Code."

session-end: print-end
	@echo ">>> Paste above into gpt-5-codex in VS Code."

# ========================================
# PLANNING PHASE CONTINUED
# ========================================
	@echo "=== Technical Requirements Document(s) ==="
	@ls -la $(TRD_DIR)/ 2>/dev/null || echo "No TRDs found. Add .md files to $(TRD_DIR)/"

trd: print-trd

check-planning:
	@test -n "$$(ls -A $(TRD_DIR))" || (echo "⚠️  No TRDs found in $(TRD_DIR)/"; exit 1)
	@test -f .assistant/plan.md || echo "⚠️  plan.md not found"
	@test -f .assistant/backlog.md || echo "⚠️  backlog.md not found"

print-planning:
	@echo "=== Planning Phase ==="
	@echo "1. Review TRD(s):"
	@make print-trd
	@echo ""
	@echo "2. Review Canvas:"
	@ls -la .assistant/canvas/
	@echo ""
	@echo "3. Create/Update plan.md based on TRD requirements"

planning: print-planning

requirements-review:
	@echo "=== TRD Requirements Coverage ==="
	@echo "Review $(TRD_DIR)/ and cross-reference with .assistant/backlog.md"

planning-checklist:
	@echo "=== Planning Checklist ==="
	@echo "✓ TRD reviewed: $$(test -n "$$(ls -A $(TRD_DIR))" && echo 'YES' || echo 'NO')"
	@echo "✓ Canvas completed: $$(test -f .assistant/canvas.md && echo 'YES' || echo 'NO')"
	@echo "✓ Backlog created: $$(test -f .assistant/backlog.md && echo 'YES' || echo 'NO')"
	@echo "✓ Plan created: $$(test -f .assistant/plan.md && echo 'YES' || echo 'NO')"
	@echo "✓ Status updated: $$(test -f .assistant/status.md && echo 'YES' || echo 'NO')"

# ========================================
# DOCUMENTATION & UTILITY
# ========================================
	@test -d .assistant || (echo "Error: .assistant/ not found. Run from project root."; exit 1)
	@test -f Makefile || (echo "Error: Makefile not found."; exit 1)

print-review:
	@echo "=== Project Review ==="
	@echo "Current status from status.md:"
	@head -30 .assistant/status.md 2>/dev/null || echo "status.md not found"

review: print-review

help:
	@echo "=== Project Startup Workflow ==="
	@echo ""
	@echo "PLANNING PHASE:"
	@echo "  make project-start        - Initialize project with TRD/Canvas checks"
	@echo "  make planning             - Full planning workflow"
	@echo "  make planning-checklist    - Verify all planning artifacts exist"
	@echo "  make requirements-review   - Cross-ref TRD with backlog"
	@echo ""
	@echo "DEVELOPMENT PHASE:"
	@echo "  make session-start         - Begin work session"
	@echo "  make session-end           - End work session"
	@echo ""
	@echo "OPERATIONS:"
	@echo "  make migration             - Handle migrations"
	@echo "  make trd                   - List TRD files"
	@echo "  make review                - Project status snapshot"
	@echo ""
	@echo "SETUP & UTILITY:"
	@echo "  make init                  - Full project initialization"
	@echo "  make help                  - Show this help message"

init: verify-env check-planning planning-checklist
	@echo "✓ Project initialized and ready"

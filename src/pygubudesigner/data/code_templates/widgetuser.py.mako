<%inherit file="base.py.mako"/>

<%block name="imports" filter="trim">
import tkinter as tk
import tkinter.ttk as ttk
import ${module_fqn}ui as baseui
</%block>

<%block name="class_definition" filter="trim">
%if with_i18n_support:
# i18n - Setup yout translator function
# baseui.i18n_translator = mytranslator

%endif
#
# Manual user code
#

class ${class_name}(baseui.${class_name}UI):
    def __init__(self, master=None, **kw):
        super().__init__(master, **kw)
</%block>

<%block name="main">
def main():
    root = tk.Tk()
    widget = ${class_name}(root)
% if not main_widget_is_toplevel:
    widget.pack(expand=True, fill="both")
% endif
    root.mainloop()


if __name__ == "__main__":
    main()
</%block>

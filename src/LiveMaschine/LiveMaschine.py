try:
    from _Framework.ControlSurface import ControlSurface
except ImportError:
    ControlSurface = object


class LiveMaschine(ControlSurface):
    def __init__(self, c_instance):
        super(LiveMaschine, self).__init__(c_instance)
        self.log_message("LiveMaschine loaded")


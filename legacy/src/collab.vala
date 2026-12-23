namespace Singularity.Apps.Lettere {

    [DBus (name = "dev.sinty.Collab.Mail1")]
    public class MailCollabBus : Object {
        private unowned LettereApp app;

        public MailCollabBus (LettereApp app) {
            this.app = app;
        }

        public void receive (string title, string payload, string from) throws Error {
            var o = Singularity.Collab.Shared.decode (payload);
            if (o == null) throw new IOError.INVALID_DATA ("not a message");
            var w = app.main_window ();
            w.present ();
            app.hold ();
            w.open_received_message.begin (o, from, (obj, res) => {
                w.open_received_message.end (res);
                app.release ();
            });
        }

        public void join (string session, string title, string snapshot, string role, string from) throws Error {
            var w = app.main_window ();
            w.present ();
            app.hold ();
            w.join_shared_message.begin (session, title, snapshot, from, (obj, res) => {
                w.join_shared_message.end (res);
                app.release ();
            });
        }
    }
}

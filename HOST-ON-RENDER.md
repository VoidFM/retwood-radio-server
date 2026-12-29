# Berkshire County radio server: Render setup

This project runs the Berkshire County Radio service and serves its radio API and administrator dashboard from one Render web service.

## Deploy

1. Create a GitHub repository and upload the contents of this folder.
2. Create a Render Blueprint from the repository. The included blueprint uses the Free web service plan.
3. Set `RADIO_NAME` to `Berkshire County Radio`, set a private `RADIO_PASSWORD` (10 to 128 characters), and set `ADMIN_PASSCODE` to your private dashboard code. Render generates `RADIO_SIGNING_SECRET`.
4. Deploy, then open the Render HTTPS address in Retwood APX 8000 2.4.0 or newer. Sign in to the radio with the server password and a callsign.
5. Open the HTTPS address to use the browser scanner. Open `/dashboard` on the same address and enter the admin passcode.

## Dashboard

The dashboard shows connected radios and their IP addresses, recent radio activity and short audio clips. Use Bans to block callsigns or IP addresses, Ban Logs to review ban and unban actions, and Admin for the Dispatch PTT, tone broadcast, SOS alert, and reset controls. The Dispatch PTT requests microphone access and transmits live voice as the Dispatch callsign. The text field is a script with local speech preview; read it into PTT to send it. Select Fire or EMS, send the tone, wait for it to finish, then hold PTT. Connected radios and scanner listeners on that channel receive the audio. IP addresses and audio clips are available only after admin sign-in. Audio and presence use the existing short rolling buffer and are cleared by Render restarts and sleep.

The Render blueprint enables the public browser scanner by default. Set `RADIO_SCANNER_ENABLED=false` in Render only if you want authenticated radio-only listening.

## Channels and capacity

The radio client supports 48 stable channel positions in three zones of 16. Edit names in `channels.json` while retaining IDs and numbering. The server imposes no radio-user cap.

Render Free can sleep after inactivity, and local files are not durable across service restarts. This is suitable for hobby and simulation use, not emergency dispatch. The radio simulation does not connect to emergency services or transmit RF.

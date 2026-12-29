# Berkshire County channel profile

48 simulator channels in three fixed zones of 16. The labels are generic simulator names; this file does not configure frequencies or real radio programming.

- **Berkshire Co Fire:** dispatch, fire ground, command, support and direct channels.
- **Berkshire Co EMS:** EMS dispatch, medical, QRS, ALS, hospital patch, air medical, standby and mutual aid channels.
- **Berkshire Co TAC:** county operations, incident command, rescue, Hazmat, mutual aid, events and training.

The radio client uses stable channel IDs 0 through 47. Keep each ID, zone index and position intact when editing names. The server has no cap on connected radios; its channel catalog remains 48 positions for compatibility.

This is a radio simulation. It does not connect to emergency services or program real radios.

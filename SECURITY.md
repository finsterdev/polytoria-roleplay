# Security

## Security between Client & Server
At no point should server scripts permit the clientside to directly manipulate the player's own, or another's data.
Events regarding data in Hidden > FinsterRP > Events are limited to readDataNet only. Editing data must be done via the server side (authenticated) and routed through the editData bindable event.

## Vulnerabilities
If you have located an invulnerability in the system regarding player data or any other kind, please head to [our discord](https://discord.gg/f3JpB5QPs8) immediately and request an audience with the repository managers.

## Extensions
This system supports custom extensions implemented with Luau. Extensions is how the entire system runs.

Base extensions provided by default will be explicitly labelled and can be disabled, modified, or removed if you so wish.
Finster nor contributors are responsible for any actions made by custom installed extensions.

## Support
Much like the wiki, **we only support the latest version of the system**. If you encounter issues on an older version, update.
Issues encountered in builds from source should be reported via Issues or the Discord.
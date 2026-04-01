SELECT d.id,
    d.name,
    COALESCE(dt.name, 'Unknown') AS type,
    dt.hardware_type as hardware_type,
    details.ip_address,
    details.mac_address,
    v.name as firmware_version,
    locations.name as address,
    locations.city,
    ds.name as current_state
FROM devices as d
    JOIN device_details details ON details.device_id = d.id
    LEFT JOIN device_assignments ON device_assignments.device_id = d.id
    LEFT JOIN locations ON locations.id = device_assignments.location_id
    JOIN device_types dt ON dt.id = d.device_type
    JOIN device_states ds ON d.current_state = ds.id
    JOIN versions v ON v.id = d.version_id
WHERE dt.hardware_type = 4
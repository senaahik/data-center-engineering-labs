CREATE TABLE IF NOT EXISTS incidents (
    ticket_id INTEGER PRIMARY KEY,
    opened_date TEXT NOT NULL,
    host_id TEXT NOT NULL,
    component TEXT NOT NULL,
    symptom TEXT NOT NULL
);

INSERT OR IGNORE INTO incidents VALUES
    (101, '2026-12-01', 'lab-host-01', 'Disk', 'Read errors'),
    (102, '2026-12-01', 'lab-host-02', 'NIC', 'Link flapping'),
    (103, '2026-12-02', 'lab-host-01', 'Disk', 'Read errors'),
    (104, '2026-12-02', 'lab-host-03', 'Memory', 'Correctable ECC events'),
    (105, '2026-12-03', 'lab-host-04', 'Disk', 'Drive offline'),
    (106, '2026-12-03', 'lab-host-05', 'NIC', 'Link down'),
    (107, '2026-12-04', 'lab-host-01', 'Disk', 'Read errors'),
    (108, '2026-12-04', 'lab-host-06', 'PSU', 'Power supply alert');

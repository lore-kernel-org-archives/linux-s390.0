Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097243;
	b=odLWYelK1Dw0tvpXTpMO0bqlcCxAblSSgHco6OgHfIq1R4psIbRL1uHTYoSmtw0Db2By
	 NDB8jV9U6KAVUjyKg2u79SwYwZ8kbwHjRPyqDfxa+W5bgAEzT9oQhoX/dFuVP0QQNk7H4
	 Zf1P0JDmVTB28IFCoFnzlSguW4/NzBqGsdvsxCXuyLCCnHvEjSU9F99OlwCRgzZWNJqbM
	 44l0/+Grbq1Hnh7HeGJ3xt+YhzJm21bik45DSIOZOxJ7LlwQY/BHvgZin4RK8T4bXARel
	 crEFiYEg8gxDt3JldOMBOS+pL0rPP862xlFnyguLOsXRGIq4gugdy8G3TytGU4LzVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RgwLZK51p2MpOw4RN0yW1k+yGisiEE0pJs8BYTKI77c=;
	b=i048aVPehcALknZpUQypfRssgWxJ/7XjKUGO2PhpgcwaDPQLLK4JgjeqEN9ig2v2Du/r
	 SAWxFdvT3EXg+rye2LtyunWXn3M/Tr6s4SKf5fxAz2fEMPoyl6ECScgByUoghxCEhHN6k
	 p7w2AMUUEzIuAYWjswdzYBaPoyAMJnc0EffHabRhd1JsfqmhmGb4Cetd17y4yPxUtPoEW
	 eOMWTkRhdmdS+7ALwXBORiEAO7HITIU3oKp72g1ddIz94PpyTMM2SnBSjzj5N7NhsyUKQ
	 vds3qJHqMr3WGpTvguAhwZnlD8TH75r9p6zOQ+DY4ZHSFKKPQ3rq+vfdbIWqHtpmazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXruI0tC;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9338606A325
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 17:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9338606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXruI0tC
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1613617b3a.0
        for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 09:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097242; x=1797702042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RgwLZK51p2MpOw4RN0yW1k+yGisiEE0pJs8BYTKI77c=;
        b=dXruI0tCboA2+UIqhHyoxjFBnzL2DEn6yz458lgvfoNWANBJssp6KSOqpcz+4EGBWR
         NtioZWPT+tzWn5bVM86hVaLVLks2Qvdl5/5wMLsKDkzhHSvNj8bXwpHDlOuPmY61pv55
         mYkdyHH5q5krX3eV2P+o9LzCw8qIoJKzfSyS0CmmkSJra/fiaeN8fNS/iAa7gFrtFs5M
         VgO3p5VwC8ncnmJYv3FSGdEb4IJn8X9oPd+NTIsKVbOiBXG9sn4Kp/Z8r3mBaXLh+57R
         RCUNNs2S7jF7AaEetpf153ih9hFOCelUuL3Xuwl623OzkJOPY7c4Ws96BfcX4+TCruxy
         gI/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097242; x=1797702042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgwLZK51p2MpOw4RN0yW1k+yGisiEE0pJs8BYTKI77c=;
        b=ysomf0ixcvM3IEagWouo/DGK/JlQu3SGgloiLMyeO6Biza0LHnUFxmSlEvgEoQBVp4
         SkbBcRHsmows73IpUSW/8Ud6rt6dqlTynJjLtS/bxdOVUJPeMd9KsHpD2sxv6D9L0und
         JmJAavDpH/UXR7K+b74nVvHBmjnOjPJHXiTr2A2dZIa+f5Fj88pnTvP4n2rk6Gp/ME+a
         nyWtAdNaEXFA43bM/MSFXuGYm+3mMFzaj0U0jyEuyYmUngyq6RON2FBlQI+KInVDUiVS
         7CbVh7mIcNIdJluwrLnmDAbYoDqnyEEPBKBGjGSE8TvZ+FI7hx/zjf2b8HKv2FVv7d3q
         2zBQ==
X-Forwarded-Encrypted: i=1; AL+hErF+h3SvCjYpaF6ELrM4/Ddr2RUZ1CkUURWuED8qSOHD1lYqycvRSirCNjJa9KJ/vRdefBFj7Spr5/+Q@vger.kernel.org
X-Gm-Message-State: AB4q+uGf1BA6iM78Ygbl6E/aRKoG6wdJJeqfetyKM8nNf2JLPMOQVpVv
	WgVPzJR2FDn0i5baEOb2q/awSeTzQ8RHpB2Ru8I0zJ8S6RmvldDkPGPg
X-Gm-Gg: AZFdTZdcOIZBYcbSDo/SyHV050oKMqzvw3XkQ/G7BJXt7wZjuYeG4SZOnq2rOfH9f+w
	jLP76MuD0YhCjVct0FskLetbv6Vz+tDEQDwwSRnKkOQO4NlrtsUvPkWVWA4aKkWv6YfLZEMj1/g
	7ibUwzAUY+cwWUb9IfvC41XbmLwwIwyV6mXQ67GHziOuSLHqGzkFiDRDkhEzOxy8zaNP2QC18rN
	+OpS9hDYGmzqYUmjr2QiqQxPBC9WBmFPzSUgQ7LaGykSdnTQX7raH5pW++j32LpJXDsdBZY159c
	VKguJxyY9sw9+VsflqJwUnjRXItuBTeJ+XpE+XrUxr5iN7VZYZXlZkRfJ1jdijR8y8ja6WIpzTh
	nn+kpqBZhm4+2nNQonpNeYRON+dU5B/+dPVATXi8MIb9jRzHurK4oxWJopTbnIboJt9fm2pEkC8
	Jhp31eEsEOcr/XhKIGVT/zvef9vKzKT8UXF3TbuGxuO3hxr2BKFOkKFzdj9lrrk8nRpvrQO1L6H
	emBPCpGUAJQmDaS26D4tMCWUQ1swh05TwltWUwsef5fxr49ecbR2AqxTRAst0CEkr6pb39rdIiz
	6mdFg1oxj31615H6hrcdDRomSu8SbhLY8qWr3ojclB18hGemEi94RZbIt7Tg7h6c2/LSGns0tP4
	cFfel7WUjVnodTWu1eDW/xmaZhbP+ckWtnMFXlAwfWc/5OCBL4O5UiWsLc6nFoA==
X-Received: by 2002:a17:90b:5844:b0:3b8:6fa6:99af with SMTP id 98e67ed59e1d1-3b8e9fecd6dmr1179218a91.45.1797097241754;
        Sat, 12 Dec 2026 09:40:41 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm4495211a91.2.2026.12.12.09.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:40:41 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	wenjia@linux.ibm.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net RESEND 0/1] net/smc: out-of-bounds read and write on the SMC-D loopback RMB
Date: Sun, 13 Dec 2026 00:40:12 +0700
Message-ID: <20261212174013.106-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Resending to netdev. The first posting on Nov 24 went to the SMC
maintainers and security@kernel.org only and got no reply; the bug was
found with an AI coding assistant, so it is public anyway. The patch is
unchanged, rebased onto net 035e85510185 where it applies cleanly, and
retested there.

Related but separate: Bryam Vargas' "net/smc: do not reuse the DMB of a
nocopy device" (Nov 28) changes how a nocopy DMB is released, this patch
checks the DMB that the peer names at attach time; they touch different
functions.

Affected: v6.10 (ae2be35cbed2 "net/smc: {at|de}tach sndbuf to peer DMB if
supported") up to net 035e85510185. Reproduced on v7.3, mainline
20eef29b7c84 and net 035e85510185; older versions were not run.

With loopback-ism a TCP peer can replay a CLC proposal of the host to an
AF_SMC listener and send the accept it gets back as confirm with a smaller
dmbe_size. The connection is attached to its own RMB with a wrong peer
buffer size, and later sendmsg()/recvmsg() on it copy past the end of the
64K DMB. Details and the KASAN reports are in the commit message.

Conditions: CONFIG_SMC, CONFIG_DIBS_LO, at least one UEID configured by
the administrator and a listening AF_SMC socket. The peer needs TCP access
to the listener and one CLC proposal sent by the target (it carries the
loopback-ism GID and the UEIDs in clear text); in the reproducer the
target makes one outbound AF_SMC connect to the peer. No credentials.
The out-of-bounds copies happen in the application's own send and receive
calls and depend on their sizes. The data written is what the application
sends; the peer does not choose it and gets nothing back. A server that
sends a banner and then echoes with a 1 MiB buffer got stale RMB contents
but did not go out of bounds.

Reproducer: C source, runs as init in QEMU. Available on request.

Tested in QEMU with KASAN on 20eef29b7c84 and again on net
035e85510185. Unpatched: out-of-bounds read
and write reports in smc_rx_recvmsg() and smc_tx_sendmsg(). Patched: the
listener never returns the connection from accept() and there is no
report. A legitimate SMC-D loopback connection (two AF_SMC sockets, mode
SMC-D confirmed through smc_diag) echoes 8 MiB in chunks of 1 to 200000
bytes without a mismatch on both kernels. No new W=1 warnings; checkpatch
--strict is clean.

Not tested: real ISM devices (s390), SMC-R, the client side (a malicious
server answering a connect).

The cursors received from the peer are still accounted without bounds in
smc_cdc_msg_recv_action(). I have a second patch that validates them; it
also stops the reproducer on its own, but it changes the SMC-R and ISM
receive paths and I could only run it over loopback-ism. I can send it if
you want it.

Threat model: an unprivileged network peer makes the kernel read and write
outside a buffer, so I read it as a vulnerability. Its reach is limited by
the conditions above.

The fix was drafted with an AI coding assistant; this is stated in the
commit message.

Lee Seong Hyeon (1):
  net/smc: check the peer DMB before using it as sndbuf

 net/smc/smc_core.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.53.0


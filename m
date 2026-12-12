Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097249;
	b=krCV4wxcTQ7MwlqFp5x0Q3MXu6+/sGFV8tkoNzh+5p9ZmELfPqrpMHAjeQmn8wbUNNsr
	 +rt2HN8I+88i5SBzx6FJjf1IDECkfLOlfp222THMwT3KnXm/KblmKYc2FgQICeSZyfHUQ
	 Gggy/HUz8nq6l7OWTxNmA+NoSZSXVGww9tsHbARGEyzB/SS3cJhegNgl6U+EBYETYYQLs
	 FnKoK9FFcUrgk2Z9ahpT7w8Yc8IzVNYdvIojjzUngUz6DjOoblBO3Tobe6rgsRxjiXhOE
	 vifdk+p2TgHot5/SKTulYTMU3e0z4hjYYM43AwA8fOI6GUcMrFjAXM5zsLwOj/xzPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mgBr3gVjjo1FnCVmBfARS3kFmY4zIN7zuee16nI9yE=;
	b=IZ80pBRW9RR48z3noY/rRdNioYsZeazMXIPvG+8Rvv3qoOYmlHaRV0mJlXmhOQ6+Qb1B
	 0nKOKMTABRa8XoBrqd5cPxxK26rK0l0ATOvl/07bPUov1d/5z1cBfQpjvYAAAuSmxxFKg
	 ehuzkUmpdpfZdFJ1x645eCf9Ogp5ahW51hf0ZR0OVOo/h4DQbKBlNGeV65unc8fe+Qxh9
	 58JyQf9zmvAkUk61iToawvqW03b3F312THk4EWIwyNL8PTRB6+BApGiB3o2EYeL8ZF6HM
	 pfb2rbAnGizfBL/YlyoDRfrMZF8E4cOSwwKmnB04azdip9ldzNbDgQvoIUFeM0+tTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiKHhXT8;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6821A606A325
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 17:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6821A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiKHhXT8
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1262641a91.3
        for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 09:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097249; x=1797702049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mgBr3gVjjo1FnCVmBfARS3kFmY4zIN7zuee16nI9yE=;
        b=SiKHhXT84UO5I1lCAQmPW4NOOx5VbiQvgQ5/YxrcPCM44vqrOT34ZmdcLnyprXkU9M
         IyNzT3+toqX1d8k5EDGByDIL5PKX1j5BFY7QpBTSSJ5OEtSJcIFFDfmdg8ye64TX3PLv
         eXlHYvPMLMQnWWwiIkWXdNj6JPfGJPhwz0y7N2lqO/Vw1E3pjfXk2WpwMXFyTQpOzN/T
         W2v9KvAD/FTHim6sGucTXIzLRRUaShGESP322HmDWPz+NhqM2cuCQecEOaoUkX56db80
         8inbC6StrIZXqEZ4BLCsrNJXYza0vKjKNQLB4z1xh+U28kSmOfodRCiQtDRUNulhOkYL
         CR0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097249; x=1797702049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mgBr3gVjjo1FnCVmBfARS3kFmY4zIN7zuee16nI9yE=;
        b=aqtemiSH+tYOAXvYWf62Er05bmFn1GoEDYoHHHdODA2JMz+G1pBA0y9v4KNhI61ORH
         FkczHmydG1AUdEi940ICsvBV/yajsj+mV1qwOGGZ2myDmq/ptHhOl8c35HVcIsmrmYMl
         0j8BAwwYNlSSV8ymAN1UlE2Gofz7M4oE57Cdm26AN/vFrzjEKIjIp/5pIryHVeqE2lQD
         TAuOIoLuK6ysNi2xTJ473B+05cAdEkrWDHxF3W0ADptL12AQ6aXAdaQpfv3fabAJcyYo
         DLWrl95LgXgmkK1v5JT3dvX58Y105XiCiHAVd0fomdn7SJxsct3si1d7i2RvbVmEF7T8
         nNvA==
X-Forwarded-Encrypted: i=1; AL+hErGFjqJs6A2qZ3aeQ/Xt9fOLwEmnsPnrtMf1AXMUQBzFRJdhL4gJB7ycIY4QmkaEg2I1kOkukyB/njAW@vger.kernel.org
X-Gm-Message-State: AB4q+uFJVhZg7/KCMzh0swsI4WdIyUlvCt7YPN62SMlnvT/dYZ9WW9Gn
	tsKo37guhAq1mmT6Fj8VxJB8nG0XFEZWvgbnL2qWNGp1veGEzm+FdrRK
X-Gm-Gg: AZFdTZdebQ5q6OJGuItvSgtPnoN8cDFddwrwpDkIWHRX/XctFnH5qOb9fy2D9jrPAqQ
	xFCxPFKiDjout5OKYo+BohA0dKZORgejBcEiEg3NFa97ntTl+12OsQDQsByDrR4W9SoMiiN9gby
	kZ+Ig6xZ1wTZAWSPxfFBeDqQUdgIm0kthbfcem/cLfz/brQUgnPgC714g0Fn7DUAXSn0BJsHqdc
	5vcwvUDBXpjO1/DlypDKi7l7tz/GZyhcYa2NOsDdC1h+q30A8hDlVtpdU3axSxzdd6ixzuHo1je
	77J9ybLq8ljWiFgBIPb1/CX5jmov+M4PGGjISQFq2sHw/x2ekiBOC9QZPOiZnUsYfcLQ9sPndc9
	PKS60kNeoSr1V/Gfjx3thO2btvWYBL1Amm+s7vnsIbaEVJ4GDnOQ038LOCbAx8NyCc78VmE2ru2
	eixSnkWsV+yfEjtL2Nt9cyL7O7zOSDuxVFK/K3qaQhPvkfurHLrsXv9M9hV9OhP7951zWVrYHuz
	KvftWpoy1fxfFs/uUi9xmS4ufjL+oYKdZTWDOoJCpxw0SfUxXnAMmnoI8jnVo7iP9BkI5ETvmGO
	WCLB8MoOmZowBfsYN+xbfUR/yNiGpH/zKBshx276au1s8K+f2KTeiAOrcL3D2me0lKamd8qcCOM
	tbtN8L4O1l6BPllp1BvUfNqi1M8qovwrkVFTwOMEwI5Jfm+YSTx03buW0fpKcbA==
X-Received: by 2002:a17:90b:5544:b0:3b5:35eb:5ea7 with SMTP id 98e67ed59e1d1-3b8e9ff56bemr1062569a91.33.1797097248727;
        Sat, 12 Dec 2026 09:40:48 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm4495211a91.2.2026.12.12.09.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:40:48 -0800 (PST)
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
Subject: [PATCH net RESEND 1/1] net/smc: check the peer DMB before using it as sndbuf
Date: Sun, 13 Dec 2026 00:40:13 +0700
Message-ID: <20261212174013.106-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174013.106-1-ihopenre@gmail.com>
References: <20261212174013.106-1-ihopenre@gmail.com>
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

With a DIBS device that supports nocopy (loopback-ism), smcd_buf_attach()
looks up the DMB named by the token in the peer's CLC accept or confirm
and uses it as sndbuf. sndbuf_desc->len is taken from that DMB, while
peer_rmbe_size is derived from the dmbe_size field of the same CLC
message. Nothing checks that the two agree, or that the token names a
buffer of the peer.

CLC messages travel over TCP, so the sender does not have to be on the
local host. A TCP peer that has seen one CLC proposal of the host (it
carries the loopback-ism GID and the UEIDs) can replay it to an AF_SMC
listener, and send the accept it gets back as confirm with dmbe_size
set to 0. The token then names the server connection's own RMB: the
connection talks to itself, with a sndbuf of 65504 bytes and a
peer_rmbe_size of 16352. The producer cursor wraps at peer_rmbe_size
but is accounted against rmb_desc->len on receive, so bytes_to_rcv and
sndbuf_space grow beyond the buffer, and once the application uses the
socket, recvmsg() and sendmsg() run past the end of the DMB:

  BUG: KASAN: use-after-free in _copy_to_iter+0x180/0x1410
  Read of size 79152 at addr ffff888003940020 by task init/96
  Call Trace:
   _copy_to_iter
   smc_rx_recvmsg
   smc_recvmsg
   sock_recvmsg
   __sys_recvfrom

  BUG: KASAN: use-after-free in _copy_from_iter+0x16c/0x1250
  Write of size 144656 at addr ffff888003940020 by task init/96
  Call Trace:
   _copy_from_iter
   smc_tx_sendmsg
   smc_sendmsg

Refuse the peer DMB if its length is not the one announced in the CLC
message, or if it is the connection's own RMB. A regular peer registers
its DMB with exactly the size it announces, see __smc_buf_create(), so
it is not affected. The callers already handle a failing
smcd_buf_attach().

This issue was found and the fix was drafted with the help of an AI
coding assistant (Claude Code, model claude-mythos-5-2).

Fixes: ae2be35cbed2 ("net/smc: {at|de}tach sndbuf to peer DMB if supported")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/smc/smc_core.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..67a6a95593e1 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -2640,6 +2640,19 @@ int smcd_buf_attach(struct smc_sock *smc)
 	if (rc)
 		goto free;
 
+	/* The token comes from the peer's CLC message. The DMB it names is
+	 * about to be used as sndbuf with the DMB's real length, while
+	 * peer_rmbe_size was derived from the dmbe_size of the same message.
+	 * Both must describe the same buffer, and it can't be our own RMB.
+	 */
+	if (buf_desc->token == conn->rmb_desc->token ||
+	    buf_desc->len !=
+	    conn->peer_rmbe_size + sizeof(struct smcd_cdc_msg)) {
+		smc_ism_detach_dmb(smcd, peer_token);
+		rc = -EINVAL;
+		goto free;
+	}
+
 	smc->sk.sk_sndbuf = buf_desc->len;
 	buf_desc->cpu_addr =
 		(u8 *)buf_desc->cpu_addr + sizeof(struct smcd_cdc_msg);
-- 
2.53.0


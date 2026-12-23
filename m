Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045312;
	b=B1aomdM8bXRIVUX1xcpgQ43Fzw9tydqxo0ZTwuU/xPj/3AjeAknVanvKIzsLFs1TUyrC
	 bbVyi6WFlmrNNngr2xbax9DACSy5udFLmDyMVFH5iZ2diyap6Sl1MIkC7JdUJzkZw+Pjq
	 XTPxcOEdfvmG08/AORSR1l9ejjClQangvWTYUQm/9wqgDSnj+Z76j1LZHngFcTBVdGYMq
	 Xkjg3MN+FTbc8/EowsVgolUr5FdftPTotnP/8oc3KGUMhRW7EFrroSeThBS3koC9/sbNj
	 YCcVMffq8BR56czFp9yMFJc78d69enWAoP6mETJvEl181rhxih6AfEmOeWhxWW8XjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
	b=OTygaGN6Ol+2v6veT5zD3Cp2BYOZZPZ8VFwnCydQKHM4h1lfX0LRe1xiehI1labb9gcZ
	 3Sr0SiJ/Uc3wUqNi0P9kfin7tvuxY8qtDKhsLe95GIOl6e12m+YJ7Ih2jIbjvCv2l9X5t
	 CxOhadF51hDYDGVFO0jLTNNRpIGeOkuIVqkwbpNQ4u8tTIniYOIAqxZEQvPfiszRxt+/M
	 PrKEiRbOXUSlBSA8kuzkkiduudc8t4PxJnYJWBCZx7m7ZenW+x1cB4oWGHEYiT+dnI77P
	 k6bNwntTkMOIxOGwfZn770D7L+RXwO4GY/WT9Wa+wj7w8NePJPTt/n/AJ72uM+D+QxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC0u8ivx;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54553606A334
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 17:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54553606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC0u8ivx
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so4431180c88.1
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 09:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045311; x=1798650111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
        b=YC0u8ivxvbmBoyDuBj9Koyno0Y32EAt1eTRlv0WFOQXo1JTni0QB9MByklUlSk+dty
         3Y+zVgy4Q+OrGCpAZF6qv9/9ysF/Hd5sekk3eTF8c6TUfKpKM11d1+aZV3u7ddqUO8Vb
         gGxKYtC1NfkqVI7BWCFmKjp9qmCyArCsIQUCf9PNnOGGttgQIyyGUuHu7RkSn13fgzWk
         vN05Byh6WiJ94kJ4FoPzdTBJMngBeBMLG/PZmXcVtiKIODMAqqKBy8Sm8FeQ4i5A4vjd
         zwjBtg1j0f/aJlj7316NoymAsgVUMA8S9eO5t5ldQRnVslrbnm/9y3PoXR1pORSU31HS
         N3Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045311; x=1798650111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
        b=l2hHD049ql7VsZXNDbpL2ApCrEhVc+a6nCDKWFjBJjm+9ZzIQlM3onWsl7x18wgbYv
         IjkxA7jC4oAAsMOWh3Y4YljXmQ+KOMlUwx6QhI1lWtwIWQjGPzX7CN/u+1yDEUIrjy3v
         m7iIIBUstKBtaQYgCfsGpH5eItztcTk7aKfmXGHU30Sewmp/p7D+LKgTRmKkvknNuJo8
         ujc2QYznT7Zr2BeC8Q1TyT9p/7QMag7XKSedHfBVaqzGSZaIf24oS1ml86F+Ew2NGtxn
         cienbkKhbzB7bk7txpg/rUbxt1joWtlV1sN6E2xhaubg7WLKZCavgt00tFeEsWbwx0Pa
         r+Sw==
X-Forwarded-Encrypted: i=1; AL+hErGUVSaX7jWxNDIaZ5Pbx+pfarjLogQZKMKgrj4Zitm1P2O1TZ5lN7v/wWaA0n05vFY/4YLUXzAWOn0R@vger.kernel.org
X-Gm-Message-State: AB4q+uFnEBRfllaHU+y7NfBHs8dXHZYlgvx7UboVxJeQCSDDD4/fzhKX
	mwAKsS3RBl4TVc1RyLucOYClLK+5O5vyC8jj0jZdEJl7KqOJrM9ZCeD4
X-Gm-Gg: AZFdTZcct9WJ+U7zzx7zbpTntqv0y9O2RBBJorwraGGKaLYfxtjMXPhwVNx2Ce4ssxL
	ilvqsnI6V669yrsKSButAeVPUtWZlKE2CA53GpmnWGFy+PaTopdPNDWFgkQHu+U9OfCSdkJC4cR
	snj+ceIpMl9zEIk1SPz5mgBver4I4wTngv5rFJfelBv1H6akvk5yPEFidj3UtgIaJrM/1+zTpol
	gpSgEAFQT04cAMyFC9iAy9QfaXxLj/baaR4aF4tuRvnaHaRqKh2Ml9i6tlgTprPvv4mQT6Fk0Ey
	4M5nCjc3iDwziw+oKmR5V12RZS34oLMswTeJPv75r+J+sv5v1OjCpjBswkzwFJE+wHq+Aq8CwqC
	Q1Yr1pE6vEYIIlJ0hM0ElUvC+xLFp7yrXAizk3gmYIEglC8BtvFbtwrZaYlVhi0RvRX2wFPCFk+
	T2oePPlCl0EdjK7nhtJDGFf49OBrsCF2bG4JhWGMyDyHR/P8Fsm1wOonQad65wmDiclqa9Oqgli
	z2YdB3oL8qQx7eUklADnxCZmhtqXAfphmgxmxgz1F0x4+DLcU0O6kEQQIA1bgj0wSh3TFiD2erF
	GqoXdHC4m40ny2YW9wPOM4XXE3jCDPkXI2tea7clsexFg12kTJ1qc3C9J0M8qyJ+k7PILBsaTLy
	UScLIGkxh5ST0Ok7vm4TQDH0xffTHUQnncxng
X-Received: by 2002:a05:701b:4509:20b0:1c4:cf99:8beb with SMTP id a92af1059eb24-1c9b7414440mr5120786c88.11.1798045311208;
        Wed, 23 Dec 2026 09:01:51 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43742796c88.5.2026.12.23.09.01.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:50 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: "D . Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 01:01:45 +0800
Message-ID: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

smc_cdc_msg_validate() overwrites conn->lnk directly when a stale CDC
sequence number is received.  This bypasses the per-link connection
count and link reference held by the connection, so the link can be
freed while conn->lnk still points to it and QP completion then
dereferences the freed link.

Use smc_switch_link_and_count() under send_lock, as the connection
switch paths do, so the old link reference is dropped and the new link
reference and count are taken.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 net/smc/smc_cdc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..bb389da 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -319,7 +319,8 @@ static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 		conn->out_of_sync = 1;	/* prevent any further receives */
 		spin_lock_bh(&conn->send_lock);
 		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
+		if (conn->lnk != link)
+			smc_switch_link_and_count(conn, link);
 		spin_unlock_bh(&conn->send_lock);
 		sock_hold(&smc->sk); /* sock_put in abort_work */
 		if (!queue_work(smc_close_wq, &conn->abort_work))
-- 
2.50.1 (Apple Git-155)


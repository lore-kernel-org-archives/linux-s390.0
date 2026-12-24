Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093974;
	b=Ylzb/VSAwXDq2UBEdkjLxReu4A+7F5gFmOB7/Ua+6+paTscWyME81+ksl8CXvD6YRslh
	 o37rb8V3IpxmkApk0YlhdwppRhIsW+q3U8OufgkQv/e/BTe/wspwin9jthg8q+82rb7PH
	 FX0Hxj+ylzBdbpdXiUu+lxbzD6DoObkYF/nSsxph5983WBGKMEEFCfWRnJvTv6NLys31r
	 lj8NPE2x28lJLUgEHCn9KMEUdq9SAdVFDYmrrUSSX/hIGUFU5vp0mDi1Gs54xRTxn3sf9
	 fXWO2aMrAdfL9cICVJUl4TGFkAzanLgvi/8T0/RrabEkJCIK0Id6DFjPNnREv3a15Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
	b=5HheEv2cZIy9iumt0jEL647dlDGK0b6PAkZey86vfr/2BY4PVJkWYOaOcJxh/M2GpQ1h
	 2VJJFScQDrstvJurCr6KWZCCXMRmND75azgs3fRxEl9Vovyv8B4HipF5cq6zCJNpaXIa0
	 EZLrVIvS3eZKG9KKMu2SHhIFvhID6MbHEnk7n47vWu7mLtCBZHEuidbexMwwJ5ENd/9lQ
	 EOhU78eHmIewyiQxaeaFIohucb6GKXgj4SMF9JTTfyztmrkIeBApdRPW0L1VROgPlmyCk
	 +V1+f9qrvP+4RbzbEGd7yC7nUvt5a5slG5UYEG1qgfjBZIcJD2m++jXRqw0TPwbYP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nJFcCA;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A70606A334
	for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 06:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A70606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nJFcCA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3256616eec.1
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 22:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093973; x=1798698773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
        b=Y1nJFcCAtj5X7yoonuKcUhct8wnaERoc2bfl6WwbKMBKThCYn/2IYCb8NAzNzvKDEi
         95Wx28qE5hUyditWOUX9sovoYqgvsDpP3Ha04+Ammw1YSfZQjlcbpyzTTo+DQlbgmesf
         OYxS65DWwi5wmkA0uX/04FbhXgdSxqPj8OUwcdfprSjV68/p4f3esbAVtWWo8i5UhSgm
         6kPrzswtHG0mDdEDKquC3njgH7I2CFZ/hVaZrZP5jJT1BfZo1J1EHrH7FThFibRKLhAj
         cMlmVvNYyhwFiFUkD44jet4azh+1SAHUjK8le+IgeMnN3KHR3ttAPUt/KdvKqCn85QHY
         2jOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093973; x=1798698773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
        b=lmoAjt61laiiDmCPzG2uXZyeZDZ5iBxQVC0KPNsVL2xXPJ5yT4sx2aMfeSTP+M2ZDW
         NSrw4cIkU9OQm1nG46hNXgMUXvQ4QemzEOnP+QuxvUOIZPuMi7DOL14/0y8ekAX4qcfK
         ta7Mf8WgSJAQFLIuIfXRUToflsxaN8oVHhp9jUG/IowspQQzDAyt/o4+YqjodjWPO19H
         CVZiTMlSkADUC/KZ4nBzPbcmgWamEnP4mvDf580Dw62hiL2g+jeeZOI7J4cx+1T8tIDD
         zmwGSo/Mz4xmJhe+QmK859LtRNh3HEzw6EKwTpAGh+ywRgWvTT6NxVCrDfOG1Mp2mxuz
         feuw==
X-Forwarded-Encrypted: i=1; AL+hErGAdZaVUstv7AYyRINaaxp98TRJik2kVP523vBwuS3NtUI9khOFCPb5epk0jbQiFBT0Qg1Kmc56bwGx@vger.kernel.org
X-Gm-Message-State: AB4q+uGHTJgDHIp9zUM7J+gfVdYEcnDGOu5zjE8AFx8nsSpWXJN5XCkl
	EyykCX0WM3fS+oNtGqzbEMfN1QbEom0Q66WWnNtsExlCF9sToEjEVljA
X-Gm-Gg: AZFdTZfuup5vEPlzrVqGCebUU7DxWMPjejFs/zCMqALfNyEXKoLfUxJBFw5TV3dKv7c
	Q1UauXWtUq1aJHgWqTGb0QN8dkhY+3kLIssSJy0aFOFoulk1bgdBJlNS/H28QEArKPy/s8i1fmc
	35jYlZSh8fQeLn1qyYLwcFBeULreis4Fn8+73+qkSM2NoNRshX5sPudFiITE6dgTytfiXU/Ecpg
	0RdSKKFQCf6JPKPkLNCcu23cLHj4V2t9ossvTXlaE2kfDsfVXRZwfpanQAlbdp2T/pDmIUYf6Wa
	HaWqAUbAa2OSOQO3uZqmbRRShrqZF4Pu2bK0jyGgds52hT7Pp/pwWB/Ts5cT7q8n5iu47cHfmsu
	hG41eV5pPlFlU7E/kd3zWfd3ECtSTBaiP2RD0FMzIGmS9gOfgNKWr61Fwpw89GhszMzYetG5g0x
	yGYC0QJMCvAgtKaEiOXjVwoR92qoZIm4t+zXo5yG/3zNNYtmByghHqfT5mbEybZ+qrLeG3pBzDl
	ifJNgNZZsWQwmJBkA8K4bPd6C7quVYERifxhoH0Sd7jpjjpbl/djDVgWF7Enrch2gC+5GE7t5Qb
	z1PKxlZMLvyEOhImVfhYbU5e6aknBAQdJQq0aBuE+MXn7xaPRRyNl7HZn4QfyGfwgEdvSbPQtL9
	sFvG1xq1BBtn7Uhw=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr11390254eec.1.1798093972717;
        Wed, 23 Dec 2026 22:32:52 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm48641854eec.14.2026.12.23.22.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 22:32:52 -0800 (PST)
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
Subject: [PATCH net v2] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 14:32:48 +0800
Message-ID: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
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

smc_cdc_msg_validate() overwrites conn->lnk directly when a
failover-validation CDC arrives with diff < 0 (meaning the peer's
sequence number is ahead of conn->local_rx_ctrl.seqno, i.e., we missed
CDC messages). This bypasses the per-link connection count and link
reference held by the connection, leaving the old link with a leaked
reference/count and the new link missing both, so the new link can be
freed while conn->lnk still points to it and later QP completions
dereference the freed link.

Use smc_switch_link_and_count() under conn->send_lock when switching
conn->lnk to a different usable link, and serialize all link-reference
ownership hazards around smc_cdc_msg_validate():

- Guard against SMC_INIT (and SMC_CLOSED) via
  smp_load_acquire(&smc->sk.sk_state), pairing with the
  smp_store_release() transitions to SMC_ACTIVE in smc_connect_rdma()
  and smc_listen_out_connected(). This ensures smc_conn_create() has
  taken the connection's link reference and initialized abort_work, and
  client handshake's unlocked smc_switch_link_and_count() has completed,
  before smc_cdc_msg_validate() can switch conn->lnk or queue
  abort_work.
- Keep read_lock_bh(&lgr->conns_lock) held in smc_cdc_rx_handler()
  across smc_cdc_msg_validate() (queuing abort_work only after unlock,
  with sock_hold() taken beforehand). Since smc_conn_free() cannot put
  conn->lnk until smc_lgr_unregister_conn() has acquired
  write_lock_bh(&lgr->conns_lock), erased conn from lgr->conns_all, and
  decremented conn->lnk->conn_cnt, this prevents concurrent
  smc_conn_free() or smc_conn_kill() from double-putting conn->lnk or
  miscounting conn_cnt. Nesting conn->send_lock under lgr->conns_lock
  matches the existing lock order in smc_switch_conns().
- Check and set conn->out_of_sync under conn->send_lock to serialize
  concurrent failover-validation RX tasklets across links, and verify
  smc_link_usable(link) before switching conn->lnk.

Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link access and clear")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
v1 -> v2:
- Fix commit description (diff < 0 means missed CDC messages, not stale).
- Target net tree and add Fixes: 20c9398d3309.
- Skip SMC_INIT (and SMC_CLOSED) via smp_load_acquire(&smc->sk.sk_state)
  so smc_cdc_msg_validate() never runs before smc_conn_create() takes
  the link reference / initializes abort_work or during client handshake
  link reassignment.
- Hold read_lock_bh(&lgr->conns_lock) across smc_cdc_msg_validate() to
  serialize against concurrent smc_lgr_unregister_conn() / smc_conn_free(),
  queue abort_work after unlock, check conn->out_of_sync under send_lock,
  and verify smc_link_usable(link) before switching.

 net/smc/smc_cdc.c | 51 +++++++++++++++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..057eb3c 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -305,26 +305,41 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
 	sk_send_sigurg(&smc->sk);
 }
 
-static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
+/* Caller must hold read_lock_bh(&lgr->conns_lock) */
+static bool smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 				 struct smc_link *link)
 {
 	struct smc_connection *conn = &smc->conn;
 	u16 recv_seq = ntohs(cdc->seqno);
+	u8 state;
 	s16 diff;
 
+	/* Skip connections still in handshake (where link ref, final link
+	 * assignment, and abort_work may not be settled) or already closed.
+	 */
+	state = smp_load_acquire(&smc->sk.sk_state);
+	if (state == SMC_INIT || state == SMC_CLOSED)
+		return false;
+
 	/* check that seqnum was seen before */
 	diff = conn->local_rx_ctrl.seqno - recv_seq;
-	if (diff < 0) { /* diff larger than 0x7fff */
-		/* drop connection */
-		conn->out_of_sync = 1;	/* prevent any further receives */
-		spin_lock_bh(&conn->send_lock);
-		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
+	if (diff >= 0)
+		return false;
+
+	/* drop connection */
+	spin_lock_bh(&conn->send_lock);
+	if (conn->out_of_sync) {
 		spin_unlock_bh(&conn->send_lock);
-		sock_hold(&smc->sk); /* sock_put in abort_work */
-		if (!queue_work(smc_close_wq, &conn->abort_work))
-			sock_put(&smc->sk);
+		return false;
 	}
+	/* prevent any further receives */
+	WRITE_ONCE(conn->out_of_sync, 1);
+	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
+	if (conn->lnk != link && smc_link_usable(link))
+		smc_switch_link_and_count(conn, link);
+	spin_unlock_bh(&conn->send_lock);
+
+	return true;
 }
 
 static void smc_cdc_msg_recv_action(struct smc_sock *smc,
@@ -483,18 +498,24 @@ static void smc_cdc_rx_handler(struct ib_wc *wc, void *buf)
 	lgr = smc_get_lgr(link);
 	read_lock_bh(&lgr->conns_lock);
 	conn = smc_lgr_find_conn(ntohl(cdc->token), lgr);
-	if (!conn || conn->out_of_sync) {
+	if (!conn || READ_ONCE(conn->out_of_sync)) {
 		read_unlock_bh(&lgr->conns_lock);
 		return;
 	}
 	smc = container_of(conn, struct smc_sock, conn);
+	if (cdc->prod_flags.failover_validation) {
+		bool abort = smc_cdc_msg_validate(smc, cdc, link);
+
+		if (abort)
+			sock_hold(&smc->sk); /* sock_put in abort_work */
+		read_unlock_bh(&lgr->conns_lock);
+		if (abort && !queue_work(smc_close_wq, &conn->abort_work))
+			sock_put(&smc->sk);
+		return;
+	}
 	sock_hold(&smc->sk);
 	read_unlock_bh(&lgr->conns_lock);
 
-	if (cdc->prod_flags.failover_validation) {
-		smc_cdc_msg_validate(smc, cdc, link);
-		goto out;
-	}
 	if (smc_cdc_before(ntohs(cdc->seqno),
 			   conn->local_rx_ctrl.seqno))
 		/* received seqno is old */
-- 
2.50.1 (Apple Git-155)


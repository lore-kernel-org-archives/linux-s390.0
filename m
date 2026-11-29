Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911465;
	b=t9bv6mKQ+efzKwbJ9/ldDPGTliEsZROasgy0ReDlp5BB8E+pIyoHemcj7pQ8bmXEC6y/
	 KblWnlRujGt215rKNS8rRJMhu1LuhsHfxG9wKw2UPBuNe7pH3MKRiSOcBiswBvwUYg78Z
	 +P1NTLRrZpinqPgB3ljZJpslEGqZ1REmO5HysyPuTqiqlV7yGbWpANZUae/l6NSQ0yQrU
	 frCcELWrE0zkPIvYKS72MuAon4w6vBuEPMkiuBWeUJhhlAZKcwB4sFNO85Jxq9HxAs5dZ
	 wOZLVT441wKsK57zJfPq+pxsUPN+oSUyo4mOtgPA37hTmP46iVaHXnY9is8tdgFmuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LKOKrg4SbqeC+hFS3XZQG465+jKzzFCxa8xCKeYR89A=;
	b=PGycSeFcxnYs2rb1fz1SahOgdFmQK5LXdUMz4qZHRVesdPePC+4r1CXEXORhxh6xN7CN
	 JTbMiPtdi3Kgt0AR9CcICV9NUHayelbWmIuwJ6xZeK5veyupMsB5wbghkyMKxqaZeAeUo
	 LvYJmKddObe+DXXKTGv/8rLtxf6HvmJDIZEV2AxMfpJROC+fe/O3oHGUZp1PgpoBrEjBL
	 pdIjSsy67rWs5MlCQiadQmwegI0qgMBJfW5bPjat4+XonwCDFAkL42y5PZsGhJGBAx4t8
	 +H//Fw/P4J7i5diZQ+0FWw1Y8mHUkqQVq2a/2R8W0PI2lt2m3R7MIZY0fVBuwko/Ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFSzpRoV;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A31606A321
	for <linux-s390@vger.kernel.org>; Sun, 29 Nov 2026 00:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A31606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFSzpRoV
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c48582654so103559371cf.0
        for <linux-s390@vger.kernel.org>; Sat, 28 Nov 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795911464; x=1796516264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKOKrg4SbqeC+hFS3XZQG465+jKzzFCxa8xCKeYR89A=;
        b=aFSzpRoV9GhvmkxkPsmVXes9W42kQ4l8uF6L+s1ks2y5WavccBTgcxjoDI6mHhhs7A
         ZeaisN/szmjtVQwKvkPONKQ55sC7i6vNp5FczjwuMAt4coMKtDdz+AF/3j2Ge07RkeSJ
         whKAK+2CrSa5E/NAoma3oLkV+4RsslvrF7TWgElphnZumpQuJhFMGTnFeBCCQMM0XeCX
         35SkNXbJu5q0oxvAQ185Lt8zZAdnRUdvKgKgWxj6Rm0SwFQe7eDqIxpejYEa82UiyqWT
         MMFvhspa+/6qQa9aS4FkFcdncSVZ4VF0DPWa8xTuJF00BE4IGlNdZ5kdgOZu1COdJ/Fw
         PRAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911464; x=1796516264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKOKrg4SbqeC+hFS3XZQG465+jKzzFCxa8xCKeYR89A=;
        b=JEzMmjnSU05FG3+EHfsjDcda67MtPOZ0o7d3u1JFmwH4sZGvDRl3G+ipL7XOKo8dlE
         WzaXnRFMDMJvlAngB6SeJxePsDqAlrRraj3vSCWxLHUvR7nOJ6IJAuvIN1H67CWYjDwy
         8WZJ/S5bvuudykkNQgpjYkP8gZhTXtD9eRsYECS5kKGqxn8YikYOO7OOyeyhKXkAat4j
         h5rWszXLV1b4xDyqOnB3UnZFNDjoRjqfdrlbWvZ2LUa26zn1nfR3hMcWa9w8FxpMFs4Y
         tfPewsDTNAxtr3UAUx9VxxnEcUaLcBdaZ14YiHyGYtBYpR9oVzbITddLd0Lwle0vQt/p
         uMnA==
X-Forwarded-Encrypted: i=1; AL+hErFUaAx350mbK4gcOB+WPW7jZ0xMF6hEH7KQzSEHF5pUzNfDZQPN0nc87jbE/LVfwYfNavLROAEGbWX4@vger.kernel.org
X-Gm-Message-State: APuU4Z90GMZRpHOxVvf8ocgvw6eXbRm1JaAZQKhXYiK3f2tEsWDYOuRO
	NUf6kIvX2m0fA7vU1QcG3bYONHo8m254W3du65/g6D49u9O2hfmi2jgHrhyyvwi+UjFDDVJ7VSF
	4JTD8a20=
X-Gm-Gg: AZFdTZcGj7BfNqw5ApA1fmNBcv07oMxM1x5OlkYHDC5MdxIZp9gtLJhZwA4uaYpUEbK
	b/2RsDc+GJ30q0VqUJ4feO4VaemV6RbkakLJuzeCz2BgB0GU2ovfwQodUdvJDn4AjZ7Ddb5vIBf
	byaYm0sODXPS7+IOGBc27szl+NS2YvCtzblFRlTa95zIteEqGQwpJlxpA+8RAdPu2/Ce0xk/llF
	oud7jtd0F1NN5xK6tm6luI+ImNPasS92h9el6UdUAQCem8puuWM7ty50GJhqKhne5l5uAH/Fky9
	5Zn3koDFyf2HFj0XU4eynVUVXaO3QaB2Qi0ZYgDRgjbnuInfDegYbycFGdDjcv1AF8GOqt6D3iS
	AKhNHsWv+mwDG7Wh0CRD4UkYplVA+JuOiejA7ufiftHE4IsEtBLJd1Rv5rJboVjAZFCL9adHwBG
	KTOzTw7fNCjiHVpV0djUucPtxzmCczxyFH4RRwVLTNF9kFEPQhieducz6MZmmXIGGy0I9mo1lKe
	opPGKvdULG08O6NthP9wjfi/l6tAKlPOd0+wXEn9cAWVbSfPi8iCkllNQ67zpzmnK+QTANxIxSj
	jD8Ebx6VSINZkZItGcFjNFl1zq6ILZfEnE6CPY2AzIcqCS5ydj+Mp4F5k1RnswIZuRCLCtor3fV
	IJOngbeoJa5zTu1RKigPPavk=
X-Received: by 2002:a05:622a:8ce:b0:537:8412:e659 with SMTP id d75a77b69052e-55d76aaa5f9mr559605871cf.34.1795911463660;
        Sat, 28 Nov 2026 16:17:43 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349ec64csm255535976d6.28.2026.11.28.16.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:17:43 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] net/smc: abort old connection when peer reuses RMB element
Date: Sat, 28 Nov 2026 19:17:34 -0500
Message-ID: <20261129001734.78551-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

If a peer repeats an RMB rkey and DMA address in a later CLC handshake,
smc_rtoken_add() reuses the existing rtoken slot. If the peer also
repeats the RMB element index, two connections in the link group write
to the same peer buffer.

After resolving the rtoken, abort any existing connection that has the
same rtoken and element index. Set rtoken_idx to -1 in
smc_conn_create() so a connection still in its handshake can't match.
Both handshake paths already hold the new socket's lock, so take the
old one with lock_sock_nested(), and keep that lock class when
smc_close_active_abort() drops and retakes it.

The abort is synchronous because, from the source, queueing the old
connection's abort_work instead looks unsafe: a close path can call
smc_conn_free() with the socket lock held and wait in
cancel_work_sync() for that work, which needs the same lock, and a
cancelled work item never drops the socket reference taken for it.

This changes existing behaviour: when a peer presents an rtoken and
element index that another connection on the link group is using, the
older connection is now aborted.

Tested on mainline in arm64 QEMU with KASAN, lockdep and SoftRoCE. With
a test-only peer that repeated the first connection's rtoken and element
index in a second ACCEPT and a second CONFIRM, the old server socket
read the second connection's data before the patch; after it, send() on
both old sockets failed with EPIPE, with no lockdep or KASAN warning.
Ordinary two-connection traffic passed with and without the patch.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: bd4ad57718cc ("smc: initialize IB transport incl. PD, MR, QP, CQ, event, WR")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 net/smc/af_smc.c    |  2 +-
 net/smc/smc_close.c | 20 +++++++++++++-------
 net/smc/smc_close.h |  2 +-
 net/smc/smc_core.c  | 46 +++++++++++++++++++++++++++++++++++++++++----
 4 files changed, 57 insertions(+), 13 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12b4..fbf710f4308818 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -356,7 +356,7 @@ int smc_release(struct socket *sock)
 
 	if (old_state == SMC_INIT && sk->sk_state == SMC_ACTIVE &&
 	    !smc->use_fallback)
-		smc_close_active_abort(smc);
+		smc_close_active_abort(smc, false);
 
 	rc = __smc_release(smc);
 
diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
index 736abfbd2aafaa..88c82a7b74efd9 100644
--- a/net/smc/smc_close.c
+++ b/net/smc/smc_close.c
@@ -111,7 +111,7 @@ int smc_close_abort(struct smc_connection *conn)
 	return smc_cdc_get_slot_and_msg_send(conn);
 }
 
-static void smc_close_cancel_work(struct smc_sock *smc)
+static void smc_close_cancel_work(struct smc_sock *smc, bool nested)
 {
 	struct sock *sk = &smc->sk;
 
@@ -120,13 +120,16 @@ static void smc_close_cancel_work(struct smc_sock *smc)
 		sock_put(sk);
 	if (cancel_delayed_work_sync(&smc->conn.tx_work))
 		sock_put(sk);
-	lock_sock(sk);
+	if (nested)
+		lock_sock_nested(sk, SINGLE_DEPTH_NESTING);
+	else
+		lock_sock(sk);
 }
 
 /* terminate smc socket abnormally - active abort
  * link group is terminated, i.e. RDMA communication no longer possible
  */
-void smc_close_active_abort(struct smc_sock *smc)
+void smc_close_active_abort(struct smc_sock *smc, bool nested)
 {
 	struct sock *sk = &smc->sk;
 	bool release_clcsock = false;
@@ -141,7 +144,7 @@ void smc_close_active_abort(struct smc_sock *smc)
 	case SMC_APPCLOSEWAIT1:
 	case SMC_APPCLOSEWAIT2:
 		sk->sk_state = SMC_PEERABORTWAIT;
-		smc_close_cancel_work(smc);
+		smc_close_cancel_work(smc, nested);
 		if (sk->sk_state != SMC_PEERABORTWAIT)
 			break;
 		sk->sk_state = SMC_CLOSED;
@@ -151,7 +154,7 @@ void smc_close_active_abort(struct smc_sock *smc)
 	case SMC_PEERCLOSEWAIT2:
 	case SMC_PEERFINCLOSEWAIT:
 		sk->sk_state = SMC_PEERABORTWAIT;
-		smc_close_cancel_work(smc);
+		smc_close_cancel_work(smc, nested);
 		if (sk->sk_state != SMC_PEERABORTWAIT)
 			break;
 		sk->sk_state = SMC_CLOSED;
@@ -163,7 +166,7 @@ void smc_close_active_abort(struct smc_sock *smc)
 	case SMC_PROCESSABORT:
 	case SMC_APPFINCLOSEWAIT:
 		sk->sk_state = SMC_PEERABORTWAIT;
-		smc_close_cancel_work(smc);
+		smc_close_cancel_work(smc, nested);
 		if (sk->sk_state != SMC_PEERABORTWAIT)
 			break;
 		sk->sk_state = SMC_CLOSED;
@@ -183,7 +186,10 @@ void smc_close_active_abort(struct smc_sock *smc)
 	if (release_clcsock) {
 		release_sock(sk);
 		smc_clcsock_release(smc);
-		lock_sock(sk);
+		if (nested)
+			lock_sock_nested(sk, SINGLE_DEPTH_NESTING);
+		else
+			lock_sock(sk);
 	}
 }
 
diff --git a/net/smc/smc_close.h b/net/smc/smc_close.h
index 634fea2b7c95b1..1fa9bc211f4751 100644
--- a/net/smc/smc_close.h
+++ b/net/smc/smc_close.h
@@ -25,6 +25,6 @@ int smc_close_shutdown_write(struct smc_sock *smc);
 void smc_close_init(struct smc_sock *smc);
 void smc_clcsock_release(struct smc_sock *smc);
 int smc_close_abort(struct smc_connection *conn);
-void smc_close_active_abort(struct smc_sock *smc);
+void smc_close_active_abort(struct smc_sock *smc, bool nested);
 
 #endif /* SMC_CLOSE_H */
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c14204..cb45c36cdce66d 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1537,7 +1537,7 @@ static void smc_sk_wake_ups(struct smc_sock *smc)
 }
 
 /* kill a connection */
-static void smc_conn_kill(struct smc_connection *conn, bool soft)
+static void smc_conn_kill(struct smc_connection *conn, bool soft, bool nested)
 {
 	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 
@@ -1571,7 +1571,7 @@ static void smc_conn_kill(struct smc_connection *conn, bool soft)
 		smc_cdc_wait_pend_tx_wr(conn);
 	}
 	smc_lgr_unregister_conn(conn);
-	smc_close_active_abort(smc);
+	smc_close_active_abort(smc, nested);
 }
 
 static void smc_lgr_cleanup(struct smc_link_group *lgr)
@@ -1625,7 +1625,7 @@ static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft)
 		 * link group by a retried handshake in the meantime.
 		 */
 		if (conn->lgr == lgr)
-			smc_conn_kill(conn, soft);
+			smc_conn_kill(conn, soft, false);
 		release_sock(&smc->sk);
 		sock_put(&smc->sk); /* sock_hold above */
 		read_lock_bh(&lgr->conns_lock);
@@ -1788,7 +1788,7 @@ static void smc_conn_abort_work(struct work_struct *work)
 	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 
 	lock_sock(&smc->sk);
-	smc_conn_kill(conn, true);
+	smc_conn_kill(conn, true, false);
 	release_sock(&smc->sk);
 	sock_put(&smc->sk); /* sock_hold done by schedulers of abort_work */
 }
@@ -2024,6 +2024,7 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	spinlock_t *lgr_lock;
 	int rc = 0;
 
+	conn->rtoken_idx = -1;
 	lgr_list = ini->is_smcd ? &ini->ism_dev[ini->ism_selected]->lgr_list :
 				  &smc_lgr_list.list;
 	lgr_lock = ini->is_smcd ? &ini->ism_dev[ini->ism_selected]->lgr_lock :
@@ -2757,6 +2758,42 @@ int smc_rtoken_delete(struct smc_link *lnk, __be32 nw_rkey)
 	return -ENOENT;
 }
 
+/* Abort a connection if the peer reuses its RMB element for this handshake. */
+static void smc_rtoken_resolve_conflict(struct smc_connection *conn, u8 rmbe_idx)
+{
+	struct smc_link_group *lgr = conn->lgr;
+	struct smc_connection *old;
+	struct smc_sock *old_smc;
+	struct rb_node *node;
+
+	for (;;) {
+		read_lock_bh(&lgr->conns_lock);
+		for (node = rb_first(&lgr->conns_all); node; node = rb_next(node)) {
+			old = rb_entry(node, struct smc_connection, alert_node);
+			if (old != conn && !old->freed &&
+			    old->rtoken_idx >= 0 &&
+			    old->rtoken_idx == conn->rtoken_idx &&
+			    old->peer_rmbe_idx == rmbe_idx)
+				break;
+		}
+		if (!node) {
+			read_unlock_bh(&lgr->conns_lock);
+			return;
+		}
+		old_smc = container_of(old, struct smc_sock, conn);
+		sock_hold(&old_smc->sk);
+		read_unlock_bh(&lgr->conns_lock);
+
+		lock_sock_nested(&old_smc->sk, SINGLE_DEPTH_NESTING);
+		if (old->lgr == lgr && old->alert_token_local && !old->freed &&
+		    old->rtoken_idx == conn->rtoken_idx &&
+		    old->peer_rmbe_idx == rmbe_idx)
+			smc_conn_kill(old, true, true);
+		release_sock(&old_smc->sk);
+		sock_put(&old_smc->sk);
+	}
+}
+
 /* save rkey and dma_addr received from peer during clc handshake */
 int smc_rmb_rtoken_handling(struct smc_connection *conn,
 			    struct smc_link *lnk,
@@ -2766,6 +2803,7 @@ int smc_rmb_rtoken_handling(struct smc_connection *conn,
 					  clc->r0.rmb_rkey);
 	if (conn->rtoken_idx < 0)
 		return conn->rtoken_idx;
+	smc_rtoken_resolve_conflict(conn, clc->r0.rmbe_idx);
 	return 0;
 }
 
-- 
2.53.0


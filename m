Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694913;
	b=oD5mtxgwMdJHT8Q3bLYmC9bRlL1JZkykvXO07n3I6Fgp3NDapTYuEt9Di/HO6Evq3Ry9
	 3JhbtUlODUUWqjwzbDnIJUghNdoui+U7aY/qHGmXhCWHa//+HOYbdSonq61N9tvBLozYT
	 InaxmL6dx7ARLSRCDj9HWgLYMmj3KTTVbq6/xMQfqoO+Wso2J0oXarQS5gttjRLIvvbCd
	 Vtsussg6Q4ulZpklkW4jXQqSfFG/F4V/YexAbDAHC9EJs9t6enQalgtBYKvGOv88Q41SB
	 q0dayMGXMFFbyCMFM3X2KyZs0jB8cPaznKccPC7RlTRzzHi/Xn1Xn2HFbmUNc2TYrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R3wNEjUOS4IgqL+LMOlPSujmbcjm0PAIX3TyCpJvm+I=;
	b=zM+rpOy/rhKHFQknBmh42lczUbTZnBmmGRICaXMK7YL6iAtrVQkVsi8yzZ7M4IAxz+aa
	 LeZN/FYL9FgP++G/2Zqc6YYLkNE1Tl6AjbuLRTVmADPRC+HW7BeUMX17xuemP26SkT7gU
	 0w3m9qTseG0wWVU8ZYMRsTsZlfpdQvpbY5E+vvHv60Bjsr9e7wFM9xUrgBoKdA94ulN9B
	 mZ4/laL6pfH1dsE2gStKemU26DlH0dQ42jNb9ID/KHuO7AYhmvFPJmAqhsPkE7eukyqS9
	 oTaYoEhzWyeEw4JUg8Ss31m6HUPeH9N6itj17EUrzpx7QYquryjImQ9FF+ZEp+Lu+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGD7B9KE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060BB606A32F
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 01:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGD7B9KE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso35359485ad.2
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 17:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694911; x=1797299711; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3wNEjUOS4IgqL+LMOlPSujmbcjm0PAIX3TyCpJvm+I=;
        b=qGD7B9KEG+U+oPq9ZIXNJLtrCkaLWM4xjqu37vcgvUURhKKH+IOgqcCQakmT1fyETV
         NLvcfSPWDYZBA0XTHPR6ESJvtII3wntlpYgNwQKWR7UgOVBtFmTT6s1Q6flfCvwtYBQi
         00sF8MhiW77S/KcLYyxkBLRAd3yOVlvQYdPorKgCOSwEAhYDIReQOOlMh7mYHwyx9vf4
         CvbyfcEf5PwzYtS2yRaGfeX5I41+AIFqL8QF3IoudLskZzqLyJIoRqNRkfgfqVTeRCO6
         Qk1nSNCL8WrWSZIp5ac5+jSEARj9LO5DtqmL+C10aHjTktblt6GxBbzbL3I/1Bbj0SxO
         SCcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694911; x=1797299711;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R3wNEjUOS4IgqL+LMOlPSujmbcjm0PAIX3TyCpJvm+I=;
        b=GTR6mksozAGj2rg6mR6VUZcvivswjObg0v5+31tiD+jrPCok9RcB3DTzpKhxE57knA
         tZFV0+HHoBq/KACvkQUFntRwKrZbR0baLysJS4gEp3jgjERnX3ul6VpuqqYsbCo9kGgT
         1FMppul7r5ENRPq3Lylj7mpYCY2cNwybDKqOIVYpBzV/UrA/pjRVwhY011qN93g38hTj
         Sl6dpasMlTkp7t8nFp93NxUfT78BoR/rYfUjdcRmKb5rHn4y9eR4qj3vF9gD2f4sjduP
         vDh7ZjILZLcQm9SJUN37JlpBJ38gr5vxfAo2H5sbY4Z7E4R/EJk4Hoj92/zty3SW6/6P
         0ZjQ==
X-Forwarded-Encrypted: i=1; AL+hErGvfz4sNY0lp4sIz7C/+DSYXXBmArtJzS+Bf8cDNj+bbwnjIgy6beETGDaFYq+dnkZ796j5PaFUO9/H@vger.kernel.org
X-Gm-Message-State: AB4q+uHI4AlM5zhB4EEpr1I+UCDMg5EBdyjXJyxZP5lZRm726g3mycMk
	p8aIRD0LvdVBdwXRdxBXTg8KupOjc7JzF/6SVgGNw5SQRiTYGUW/YmWv
X-Gm-Gg: AZFdTZeYxyG6ghQHQTc6O69RE6oB86JYW7pIX8JP54dhcxvftt/L4vB6V1coXNAH8xn
	oj2iXsQgl7XNi38yJcXXVRE0J9kDiCLE2TpO7CqawoyOAtZ20aTDLajAD97GkEbi4LhDR0CE4SA
	1TJhLGboZUPDm1fBEvfbpaIfkBIZFp+BbBG5HYMWLkFcqJHpVrUbrP7JG4RMoOy3bUA8ozeeiM6
	16vdtaZ1SJtKY4Be/g5tzXZZlm0wMRBO0FOkbV5WWEzByY7UOrEHRHYKeZt2ITSgMqy9OPfSv/X
	/+6CXVAJhj6LYMIvd769zhg/vfuROy5T+y8SDWKuX5Up1t1q5ElPidH7kmx61dRnSrKP31UWv0t
	6IZWVoKmCQFmmKKPYmAqe+HgsWzrt9SGqc/+YNdsczXH4+YYFAVIYNHzLz2SA8ysEK+Ke7elwn1
	yZXFhV1xrKOKv5KKYYrOd63jp65iY8y74AotbjdJoRfpuFoHCXenSoA/LLTumuT7ZbBmBv7RbIV
	IPPdGuzvmE2QDQcvRW7IECDcZP7NXpGrao+nFUiZEjDf+Xys9izGhVq66dDiOyvx95YzB3uc6fU
	pE5GPyj316KTK6XCPBSWiIg=
X-Received: by 2002:a17:90b:3a10:b0:3ac:7c52:fae5 with SMTP id 98e67ed59e1d1-3b5e06a258amr11353589a91.50.1796694911203;
        Mon, 07 Dec 2026 17:55:11 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm1544440a91.12.2026.12.07.17.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:55:10 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v6] net/smc: serialize clcsock release against CDC receive path
Date: Tue, 08 Dec 2026 09:55:00 +0800
Message-ID: <179669490097.11644.9133115418925062106@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In smc_cdc_msg_recv_action(), receiving a close or senddone flag writes
RCV_SHUTDOWN to smc->clcsock->sk->sk_shutdown while holding only
bh_lock_sock(&smc->sk). Meanwhile __smc_release() drops the socket lock
and calls smc_clcsock_release() (which clears smc->clcsock and calls
sock_release() under clcsock_release_lock) before calling
smc_conn_free(&smc->conn). Even on paths that call smc_conn_free() first,
an in-flight SMC-R softirq that already looked up the connection in
smc_cdc_rx_handler() can still enter smc_cdc_msg_recv() concurrently with
smc_clcsock_release() and dereference or write through a freed clcsock.

Free the SMC connection before releasing clcsock in __smc_release(),
matching smc_close_active_abort() and smc_close_passive_work(). Because
smc_conn_free() sets conn->freed while lock_sock(sk) is held and
release_sock(sk) synchronizes on sk->sk_lock.slock before
smc_clcsock_release() runs, checking !smc->conn.freed under
bh_lock_sock(&smc->sk) in smc_cdc_msg_recv() guarantees that no CDC
handler accesses smc->clcsock once smc_clcsock_release() can start.

Moving smc_conn_free() ahead of the clcsock release also moves its
cancel_work_sync(&conn->abort_work) ahead of the lock-drop window that
previously gave a lock-starved abort_work a chance to complete. Since
smc_conn_abort_work() itself takes lock_sock(), a work already blocked
on the lock would deadlock against the cancel_wait. Cancel abort_work
with the lock dropped first, mirroring smc_close_cancel_work(), and
compensate the scheduler's sock_hold() when the work is dequeued before
running, both here and inside smc_conn_free() where the same leak exists.
The pre-existing deadlock pattern in the remaining smc_conn_free()
callers is unchanged by this patch and deserves its own fix.

abort_work was only initialized in smc_conn_create(), so a socket that
is closed without ever connecting would cancel an uninitialized work.
Move the initialization to smc_sk_init() next to the other conn work
items, which initializes it for every socket regardless of whether a
connection is ever created.

The send path can observe the same detached or freed clcsock:
smc_tx_is_corked() dereferences smc->clcsock under lock_sock(). Guard it
on the same conn->freed check (plus a NULL check); the access itself is
race-free because both the writer and this reader run under lock_sock().
This only avoids the clcsock dereference on a dying connection; it does
not otherwise prevent transmit activity, which the existing EPIPE and
conn->killed checks in smc_tx_sendmsg() continue to govern.

The freed flag is written under lock_sock() but read under bh_lock_sock()
in softirq context, so the writer side and the smc_conn_create()
initializer use WRITE_ONCE() and the CDC reader uses READ_ONCE() to avoid
a KCSAN data race, as pointed out by Willem de Bruijn.

Found with an LLM-assisted code review tool and verified by inspection on
v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to lack
of an SMC-R/SMC-D setup.

Fixes: 46c28dbd4c23 ("net/smc: no socket state changes in tasklet context")
Cc: stable@vger.kernel.org
Signed-off-by: Qican Ma <goonsomeway@gmail.com>
---
v6: initialize abort_work in smc_sk_init() instead of smc_conn_create()
    so that cancel_work_sync() in __smc_release() never runs on an
    uninitialized work when a socket is closed without connecting, per
    the sashiko review.
v5: cancel abort_work with the lock dropped before smc_conn_free() in
    __smc_release() so the reorder cannot tighten the pre-existing
    lock_sock()/cancel_work_sync() deadlock, and compensate the
    scheduler's sock_hold() when abort_work is canceled before running,
    per the sashiko review. Reword the tx corking paragraph: the guard
    only avoids the clcsock dereference, per Mahanta Jambigi's review.
v4: correct the Fixes: tag to 46c28dbd4c23, which introduced the
    tasklet-context clcsock write, and extend the conn->freed guard to
    the tx corking path, per Mahanta Jambigi's review.
v3: use WRITE_ONCE() for conn->freed in smc_conn_free() and
    smc_conn_create(), READ_ONCE() for the CDC-side read, per Willem de
    Bruijn's KCSAN data race review.
v2: resend via direct SMTP to fix line-wrapping corruption in v1;
    verified clean git am on net/main both standalone and on top of
    Bryam Vargas's v9 CDC cursor bounds series.

 net/smc/af_smc.c   | 16 ++++++++++++++--
 net/smc/smc_cdc.c  |  3 ++-
 net/smc/smc_core.c | 13 +++++++------
 net/smc/smc_core.h |  1 +
 net/smc/smc_tx.c   |  6 +++++-
 5 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a1..050add3ef1f 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -313,13 +313,24 @@ static int __smc_release(struct smc_sock *smc)
 	sk->sk_prot->unhash(sk);
 
 	if (sk->sk_state == SMC_CLOSED) {
+		if (!smc->use_fallback) {
+			/* abort_work takes lock_sock() itself; cancel it with
+			 * the lock dropped so that the cancel_work_sync() in
+			 * smc_conn_free() cannot deadlock against it. The
+			 * sock_put() compensates the sock_hold() of the
+			 * scheduler when the work never ran.
+			 */
+			release_sock(sk);
+			if (cancel_work_sync(&smc->conn.abort_work))
+				sock_put(sk);
+			lock_sock(sk);
+			smc_conn_free(&smc->conn);
+		}
 		if (smc->clcsock) {
 			release_sock(sk);
 			smc_clcsock_release(smc);
 			lock_sock(sk);
 		}
-		if (!smc->use_fallback)
-			smc_conn_free(&smc->conn);
 	}
 
 	return rc;
@@ -404,6 +415,7 @@ void smc_sk_init(struct net *net, struct sock *sk, int protocol)
 	INIT_WORK(&smc->tcp_listen_work, smc_tcp_listen_work);
 	INIT_WORK(&smc->connect_work, smc_connect_work);
 	INIT_DELAYED_WORK(&smc->conn.tx_work, smc_tx_work);
+	INIT_WORK(&smc->conn.abort_work, smc_conn_abort_work);
 	INIT_LIST_HEAD(&smc->accept_q);
 	sock_lock_init_class_and_name(sk, "slock-AF_SMC", &smc_slock_key,
 				      "sk_lock-AF_SMC", &smc_key);
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df32..34c654e6600 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	if (!READ_ONCE(smc->conn.freed))
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c14..1f0e8bd3264 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1276,6 +1276,7 @@ static void smc_buf_unuse(struct smc_connection *conn,
 /* remove a finished connection from its link group */
 void smc_conn_free(struct smc_connection *conn)
 {
+	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 	struct smc_link_group *lgr = conn->lgr;
 
 	if (!lgr || conn->freed)
@@ -1284,7 +1285,7 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
-	conn->freed = 1;
+	WRITE_ONCE(conn->freed, 1);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -1298,8 +1299,9 @@ void smc_conn_free(struct smc_connection *conn)
 			smcd_buf_detach(conn);
 	} else {
 		smc_cdc_wait_pend_tx_wr(conn);
-		if (current_work() != &conn->abort_work)
-			cancel_work_sync(&conn->abort_work);
+		if (current_work() != &conn->abort_work &&
+		    cancel_work_sync(&conn->abort_work))
+			sock_put(&smc->sk);
 	}
 	/* The handshake can retry another device or SMC version with this
 	 * connection, so it must never stay registered in an lgr it left.
@@ -1780,7 +1782,7 @@ void smcr_lgr_set_type_asym(struct smc_link_group *lgr,
 }
 
 /* abort connection, abort_work scheduled from tasklet context */
-static void smc_conn_abort_work(struct work_struct *work)
+void smc_conn_abort_work(struct work_struct *work)
 {
 	struct smc_connection *conn = container_of(work,
 						   struct smc_connection,
@@ -2096,12 +2098,11 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
-	conn->freed = 0;
+	WRITE_ONCE(conn->freed, 0);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;
 	init_waitqueue_head(&conn->cdc_pend_tx_wq);
-	INIT_WORK(&smc->conn.abort_work, smc_conn_abort_work);
 	if (ini->is_smcd) {
 		conn->rx_off = sizeof(struct smcd_cdc_msg);
 		smcd_cdc_rx_init(conn); /* init tasklet for this conn */
diff --git a/net/smc/smc_core.h b/net/smc/smc_core.h
index bff4c9e1779..c4ca3fba398 100644
--- a/net/smc/smc_core.h
+++ b/net/smc/smc_core.h
@@ -596,6 +596,7 @@ void smc_rmb_sync_sg_for_cpu(struct smc_connection *conn);
 int smc_vlan_by_tcpsk(struct socket *clcsock, struct smc_init_info *ini);
 
 void smc_conn_free(struct smc_connection *conn);
+void smc_conn_abort_work(struct work_struct *work);
 int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini);
 int smc_core_init(void);
 void smc_core_exit(void);
diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 0f0c6df3bf2..a69809474df 100644
--- a/net/smc/smc_tx.c
+++ b/net/smc/smc_tx.c
@@ -126,8 +126,12 @@ static int smc_tx_wait(struct smc_sock *smc, int flags)
 
 static bool smc_tx_is_corked(struct smc_sock *smc)
 {
-	struct tcp_sock *tp = tcp_sk(smc->clcsock->sk);
+	struct tcp_sock *tp;
 
+	if (smc->conn.freed || !smc->clcsock)
+		return true;
+
+	tp = tcp_sk(smc->clcsock->sk);
 	return (tp->nonagle & TCP_NAGLE_CORK) ? true : false;
 }
 

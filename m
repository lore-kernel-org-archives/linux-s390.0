Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350841;
	b=zcVEAN4b7N3A/IbNrsGb/ZSYd3K9/vHjHDI7rDKA/U47WMqD3U9xYuOYcYob7AzRwEMa
	 EkPYgN9MoHzJ2JF6ILbDA74m26e6PPbKiQkdB5yvEvcq7aYCEVNIrEdMAkuaKhdUo4uXR
	 I51obLhzttG4HULniOuTTermbVIoElyKLHCiXX8Mf1rOvtNNJ4ChaxPVptk7t4VmaVpXe
	 MTMtAH8HuQHFmceA7XKd6ociqgSSqQdnScBOfY/kX34sCjpgHYr2o+L5JuJXoYbnsbNSi
	 o8iZUOCD9D2GVhv0vlVPWFE//ibPq2Y/HEaX8mt9TH+kaPNoYIK4KQeuxTbfGwIxllw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I0NCXdhZmkuqJHKnOWFtSWY1aPl05cjh9okQ8J5iukI=;
	b=WAto7CS4nVMCpaMKlYipvpaNfLq9l8jVAmFGIOEd9H91YNzb03cQjhEATSax+ilPUW1t
	 SGqFj5+5NXA0f72v3vRP2eIwXlUQ920BEr3Zeib+W/pACth4SgSbtxWa919lUhmN4sf2I
	 k0bweUQ3x1h6nWvmXYIWqdHSwm9JEawJDLl7N3Ds8YVXJEE6yjC+RQ3G+S2sTf4KpsLO4
	 P/7E6GoXBy20XGRKccm1en671BPVdGC6AG6B9QZEmdIns4szbi61Pdh5Nj7JBb0TQEv+H
	 C9GQ1YSIbZC2n4NfxqclD/IyrcFZYwWE8FRi4dpR7pIt83+s1jgaX1qCx9DWWl7Nd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9DtRlJQ;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B07606A683
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 02:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B07606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9DtRlJQ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so104990b3a.0
        for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 18:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350839; x=1796955639; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0NCXdhZmkuqJHKnOWFtSWY1aPl05cjh9okQ8J5iukI=;
        b=W9DtRlJQHritOjEPyXg34y8g5eVxg9iWoMoawHtnbjAbc9R7X+WDEy24pEq/v2usqp
         11WdIsiLuiFV9l9Wl27aLOzx0p9TbRncaAFK0mg3Rp+4iySziM0FUBJ76xGdGo8m/mr1
         mqTPQFNfxXtIqnSQgK8qQm+a+GA5ahUcRk+nQTbd0hVyLF4WOJO9cGdY2x0uKP+is/Ha
         IAzayFkGAlZwQUe7VLMu4JgR5sNjLQ2VIo+pVi/Xb9blsBjXU4ejv+/TAws1eum+cpyR
         my5Lzu253C1w80Rsmm8zc7XqdjagV/UP8REyhMg9Owx18zwm0Mf++ngNsxO1ngL6uIug
         KXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350839; x=1796955639;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I0NCXdhZmkuqJHKnOWFtSWY1aPl05cjh9okQ8J5iukI=;
        b=Kz0tnIr0A7/0Q9XEGoRoiSW6bZOdAnP4NBKfVAAfDLSF0IdWrpg0KhvLYoAGu24035
         vGeH7ft8nb0PO6uG2LhlbxNxiQwL7qrTnqE71efSM9FX/QYIRNOHBz4RN6fuYpRyMWVI
         cO0dcrIMBduYqxqYdwc9hZyM4VKM20PSlYv3G0E1k7Rp1oaF4rvCc5kU5RM53Gnqyhk4
         QeEfXSE7YiUYBtePAIiQ8nm8NR3FlAhS7ph/1BPO8OV5n72DMpkQNRHeoGcsjYC03TWE
         gTff+A1Zwjece2gylEh8AqRI4/VLDLSQJecMI0YODEb/KUeqs+EJ+B0qb7Of7AzpG9aT
         uAUA==
X-Forwarded-Encrypted: i=1; AL+hErEG1V4knPb8icI92DW3j7bJFL+x5BUy39hRxf/rfbWXwXMFyHDFP9gTmz38kiTvyl0gW93JQlpFq5Y5@vger.kernel.org
X-Gm-Message-State: APuU4Z9QV1xCImsNN3Roo2G+ICl9qnczzyuTpydcwnpw2GgRDFAehYmj
	S54IJLyR22Vx9GR9gHw3/4Ff6x/wVs7MjK75YNlGRmRJQOg9flOGP9S7
X-Gm-Gg: AZFdTZeB38ADgWKPUTIQn9AO0Re0uyx0F2R/YxPzPxp7VHzX2LQFdYMZHfWfsk0IM4k
	9CE65v3gC5JNUBmVauiEHxeqcp5xnNfWKKQ2xv11ijwDedp7p+ccjVbExaQStlvflH7V0PhSvEl
	zPHsPN4grbruKbtg+OJDOGqnYFysi2kGieCiLD2oF17+ru7yB12AfwplRR36kISDwJgO2mJC1+J
	mmEPNHoH3Tu61T/p6MDIZZMjp6Iz0kipBTERwWaDMhYHXvZfhkfUo33NAmDn5XFjwP7urwZVZlp
	eJN243lMOzj0WZUxnMVG2ZDEUN9QfQGIEh7K5nqVsGbaYia9iqTVRSfxkeJd4YlTnDZ+mne+al3
	Z2Iy2/wCO7rX+i9vV5GQYYnEFhd38ysMamLH0Q2yJ99IhipesQ3OucE+/ZNW8trVMwHAjFqSpvQ
	J1pbFNwgk37QKlIhq1J/aaeGySGX5U2sz+/qcmv+AL/5HtW/MCU5p+0dV4BdWulAHINu8qYJUSw
	HbgMM44w9dHYdJQ2b++i2D+Lw9nr2C6uvw3DoQCvfi/3xQo3kFlDF+vn7yXDQS+8ofcyPcz4RaV
	LW6uhPppiYav3+2YRA4b5pvaTvVrKzHAncyKhNFU+wbvphSLgHKx+l5Ug/PJh8frasov2pZfGJL
	xjovvm8V+Pblq6uefYcbLzjeak365pdEzQbA=
X-Received: by 2002:aa7:8894:0:b0:8a5:97ca:1389 with SMTP id d2e1a72fcca58-8de2c860312mr754355b3a.15.1796350839195;
        Thu, 03 Dec 2026 18:20:39 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm514081b3a.34.2026.12.03.18.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:20:38 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v4] net/smc: serialize clcsock release against CDC receive path
Date: Fri, 04 Dec 2026 10:20:29 +0800
Message-ID: <179635082914.26472.6075133370101625319@gmail.com>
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

The send path has the same class of race: smc_tx_is_corked() dereferences
smc->clcsock under lock_sock(), and a sendmsg() that acquires the socket
lock in the release window can still observe a detached or freed clcsock.
Guard it on the same conn->freed check (plus a NULL check); the access is
race-free because both the writer and this reader run under lock_sock().
A dying connection is reported as corked so no further RDMA writes are
triggered while teardown is in progress.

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
v4: correct the Fixes: tag to 46c28dbd4c23, which introduced the
    tasklet-context clcsock write, and extend the conn->freed guard to
    the tx corking path, per Mahanta Jambigi's review.
v3: use WRITE_ONCE() for conn->freed in smc_conn_free() and
    smc_conn_create(), READ_ONCE() for the CDC-side read, per Willem de
    Bruijn's KCSAN data race review.
v2: resend via direct SMTP to fix line-wrapping corruption in v1;
    verified clean git am on net/main both standalone and on top of
    Bryam Vargas's v9 CDC cursor bounds series.

 net/smc/af_smc.c   | 4 ++--
 net/smc/smc_cdc.c  | 3 ++-
 net/smc/smc_core.c | 4 ++--
 net/smc/smc_tx.c   | 6 +++++-
 4 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12..1d8a602729c1 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -313,13 +313,13 @@ static int __smc_release(struct smc_sock *smc)
 	sk->sk_prot->unhash(sk);
 
 	if (sk->sk_state == SMC_CLOSED) {
+		if (!smc->use_fallback)
+			smc_conn_free(&smc->conn);
 		if (smc->clcsock) {
 			release_sock(sk);
 			smc_clcsock_release(smc);
 			lock_sock(sk);
 		}
-		if (!smc->use_fallback)
-			smc_conn_free(&smc->conn);
 	}
 
 	return rc;
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..34c654e6600b 100644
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
index a3164201c142..92efb1b457a9 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1284,7 +1284,7 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
-	conn->freed = 1;
+	WRITE_ONCE(conn->freed, 1);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -2096,7 +2096,7 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
-	conn->freed = 0;
+	WRITE_ONCE(conn->freed, 0);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;
diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 0f0c6df3bf2c..a69809474df5 100644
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
 

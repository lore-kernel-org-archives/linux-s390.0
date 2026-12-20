Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755961;
	b=0aTZbCRiBicd2VtjyC+Z/3Ev4kmzZiuB6bzleHhraaI18gN+oW+L8+e5xmNSIs5gNHqL
	 Ogb2rRrBly62V7STwk3693JInUnjE9anlgboqLeMRH2wa1yhFSv6uk5ocl9SSKw8T9h2c
	 xzd/J2GbTchJIzLxqYGh4aEAQ3AKcrh4DnHsa94nMia9jasa5z3diCgqKci3qDoeGETx9
	 Y1797OuvwvZHJ9hPTRNkJoCawdOyBgHg6K4H1u0GZb4y+ibPnBctkyYhZTPoljfoCutbb
	 ArtsLgDDOej6siJbr7G58wEAn4PEHM74TPo+jX/A6/zcvynB0Ei3Kp9PdJRz9t5GWUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XOMtLAvWdHM0BrD9/n/1IWjsNTssgqkNvC+lFgX8pCc=;
	b=t3yFrUQOOACIkANkAQ/H64blfachfKEtKjv+VVRpUlFhfLSFFixREPj9EsBJQGSvW4yA
	 SMaq8TNNk6NwXTgaLYMKWlGmcYYFk/qf8JGmUPV3HjWbzGdXmK7AR/NVL2zy4nXFFgDku
	 NMiSpEIacQPR60lBZGc3ud5i0TA8rxDopmnEUI3c7IA71wkDhbtDDt2GO6Q5xYrN2ESCH
	 pTBi9MgPlYc479QrZsMRW4WePL4b/MOVZi1aMH7XK7Xnz7c7dy4tFySNXXWJbaI6sLhaD
	 uicQdytRRsjo/npKgEac+9LY6aE5Vl/RwPmMOvvW+aD/8zigwDlb4R5+kWMyJuR6Xfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgoR0va0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFEB606A6B7;
	Sun, 20 Dec 2026 08:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgoR0va0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755961;
	b=xubEnzFk+VCtnSD+R0yiic66Y6qbUoi206jJ24v/9Nue6kXNhHNgSRKqyD3STJcBF7Ym
	 K0Em7QeCdZzfyilwUg+UhDOQTU2VXmnc/HsSMlAOQtH80OLiKqlz1UnNlcEE7wC+b5+So
	 3NgTxbQc3n2ZRydgugAFJankAmGFR+P2rjI5ZLFXQYu5yC7tzO5TUl9FFhfn+il0YVRnI
	 GjlA05cuWr3dOpSr3NDAa/XG/53/iNKAMWGRM8AtuN2a9a5NiE0M7mc/PLTEf8+X8Dlvy
	 l33iWXcDTnIBv9Xzq5Q3GAdbsufImvlrQl82QWSMchTu8nVGRjQc+zQe7NYk/z0s5zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XOMtLAvWdHM0BrD9/n/1IWjsNTssgqkNvC+lFgX8pCc=;
	b=2o24c0GoOvI9eJrqG5pAzPSLgdBlV2AqNbEkMr1f0qbQlwQpnStZJEe1qH+oMLSoD+Mh
	 E6tbh59Ny/K0X/7EnyHFBkPsQ5GCBzDhP5wrb67I8oNvh1FhvVeQhDfMs5h+7kbAWsg4j
	 /ZelHWb8XdkSE/uLcKMonHt8M2SKFvLRKSh8cSTteHojOD3CqMCMblZfHeX513Dc7c6eY
	 Tspqk6FcMxvXNZP06WgXzgrs/+c+v+sWGM7FsmzcNGzWs3Ns9M+bSGuEdv3Zzk6acIuEz
	 unHVeM+ErQMKOqrzTslPo61wEwIBx8/6w2Rsaj+k14wq4mJ8utlolxKpdDwZ3IKj7pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 272901F00AE7;
	Sun, 20 Dec 2026 08:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755961;
	bh=XOMtLAvWdHM0BrD9/n/1IWjsNTssgqkNvC+lFgX8pCc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FgoR0va0VPVqsviHkWaeiYPsXycdt3zeo0pVkI7Ml8X4sbD/TzMbejZlIK9Tb9HUe
	 NSovyqm3ptUtzcrrPlKyeopy/C/belgmv5RlbaN+lyA7pnC4BolLJrpjT8Sic+mqt1
	 5I2DdHWyW5BEY+pku1ryTsdVcPG6Dcqf/YpZMLlU3JjBQFkHYd3ZG2eF561LuiDNN+
	 0BohT3MiczQ2TcoRv+wSIZjzAFSlIUN4YUNIpuwhhWbDoSzQCjnLbYDL9tn6fiIQVu
	 1PdAl6kY/R9b+M+JAXN5j2v40wfUUDojSvjBcIHrQZ6vDWHLQlJGmOrVHTm8AOVyor
	 ztcVL+nD/GJww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C95955BE5;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:25 -0500
Subject: [PATCH RFC net v6 10/10] net/iucv: forget a SYN that the device
 reports unreachable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-b4-disp-d4e86ca3-v6-10-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
To: Willem de Bruijn <willemb@google.com>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Alexandra Winter <wintera@linux.ibm.com>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, 
 Thorsten Winkler <twinkler@linux.ibm.com>, Simon Horman <horms@kernel.org>, 
 linux-s390@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=6683;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=wgArP5A33jmUPNmf4+XOS9RSl8AfbZGll/FjrWNmqBM=;
 b=YyD/DRZMD/1Y8rIX8X13t8RwEHwAWhw139iUusWeTvd0b+6RN95hl5vfM2wvmQp4s01OG/Zmd
 Eo1nwDa0w6vDwtawkHa8t+XpaYrTsrs716dqfVx1aveCm/jN6VziFH7
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

When a HiperSockets device cannot reach the target of a frame, qeth
reports TX_NOTIFY_UNREACHABLE, or its delayed form. af_iucv acts on it
only for a connected socket: for a SYN, connect() waits at least until
its timeout and returns -EAGAIN. And since a HiperSockets socket now
sends only one SYN ("net/iucv: record that a HiperSockets socket sent
its SYN"), a later connect() on it sends nothing and waits again.

Clear syn_sent when the SYN is reported unreachable: a socket in
IUCV_BOUND has sent no other frame. The next connect() sends a new SYN,
and SO_MSGLIMIT can be set before it; the connect() that sent the first
one still waits at least until its timeout. Other transmit errors
leave the flag set: they do not say whether the peer got the SYN, and a
second SYN could make a second child. The flag is now written outside
the socket lock too: read it with READ_ONCE() where the owner reads it.

Cc: stable@vger.kernel.org # 6.18.x, with the whole series
Tested-by: Hidayath Khan <hidayath@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6:
- no code change; Tested-by from Hidayath, who ran a connect() to a
  user ID that does not exist [8]. The device reported the target
  unreachable, and in 12 of 12 cycles, across two builds, SO_MSGLIMIT
  was accepted again right after the connect() timed out. The same
  socket connected again once the peer was back
- v5's notes said that the connect() that sent the SYN is not woken by
  the notification. It is: by the free of the SYN on every kernel,
  through sk_write_space(), and with this series, for a SYN first
  reported as pending, by 9/10's wake too. After that wake-up,
  __iucv_sock_wait() no longer sleeps, as it prepares its wait only
  once (Hidayath's report [15]), so the call polls until its timeout
  and comes back late. With a 1 s send timeout and the SYN failing
  during the call, connect() returned -EAGAIN after about 1.3 to 1.4 s
  on v5 and v6, and 2.3 s on net, busy for most of that time. So the
  commit message now says that connect() waits "at least" until its
  timeout, and it is shorter
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-10-0bce531e20d0@proton.me/
AI review of v5 10/10: https://lore.kernel.org/all/sashiko-outbox-250971@kernel.org/

checkpatch asks for a Fixes: tag because of the stable line. There is
none to give: what this patch repairs comes with 1/10, and on net
without 1/10 it changes nothing a caller can see.

The code of this patch is the same in v6. In the tests run for v6 it
runs as part of the series: two tests in the 9/10 notes connect the same
socket again after a delayed or an immediate unreachable report on its
SYN, with one child at the listener. v6 gives v5's result in v5's
default, z/VM and opt-in tests (cover letter). v5's notes (link above)
have the tests of this patch.

By inspection: a socket in IUCV_BOUND has sent no frame but its SYN, so
the report is about the SYN. Every other frame goes out only on a
socket that is or was connected, and no socket goes back to IUCV_BOUND.

The AI review of v5 raised four races on this patch. They stay as they
are: by inspection, each gives a peer on the LAN nothing it cannot
already do on net with frames of its own [6].

Not changed: a SYN that the device delivered and nobody answered, or
one lost with no report, still leaves a socket that cannot connect
again [9][10].

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 4b1bf00cf2cd..f65c7d110f8b 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -93,8 +93,8 @@ static void afiucv_hs_fin(struct sock *sk)
  * @mask:	the AF_IUCV_PEND_* bits to apply
  *
  * A socket closed meanwhile takes none. The test is SOCK_ZAPPED, since
- * __iucv_sock_close() leaves IUCV_BOUND as it is. A socket whose SYN could
- * not be sent after all takes no reply to it.
+ * __iucv_sock_close() leaves IUCV_BOUND as it is. A socket that has no SYN
+ * out takes no reply to one.
  *
  * Context: Process context, under sk_lock.slock.
  */
@@ -106,7 +106,7 @@ static void afiucv_hs_apply(struct sock *sk, u8 mask)
 	iucv->hs_pending &= ~pending;
 	if (sock_flag(sk, SOCK_ZAPPED))
 		return;
-	if (!iucv->syn_sent)
+	if (!READ_ONCE(iucv->syn_sent))
 		pending &= ~AF_IUCV_PEND_SYNREPLY;
 	if ((pending & AF_IUCV_PEND_SYNACK) && sk->sk_state == IUCV_BOUND)
 		afiucv_hs_synack(sk, iucv->hs_pending_window);
@@ -930,8 +930,8 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 
 	lock_sock(sk);
 
-	/* A HiperSockets socket sends one SYN: wait for the reply to it */
-	if (iucv->syn_sent) {
+	/* The SYN is out: wait for the reply to it */
+	if (READ_ONCE(iucv->syn_sent)) {
 		err = 0;
 		if (memcmp(iucv->dst_user_id, sa->siucv_user_id, 8) ||
 		    memcmp(iucv->dst_name, sa->siucv_name, 8))
@@ -1819,7 +1819,7 @@ static int iucv_sock_setsockopt(struct socket *sock, int level, int optname,
 		switch (sk->sk_state) {
 		case IUCV_BOUND:
 			/* the SYN gave the peer msglimit as its window */
-			if (iucv->syn_sent) {
+			if (READ_ONCE(iucv->syn_sent)) {
 				rc = -EINVAL;
 				break;
 			}
@@ -2339,7 +2339,7 @@ static int afiucv_hs_callback_rx(struct sock *sk, struct sk_buff *skb)
  * as it is. A frame finds such a socket only if it was looked up before
  * close() cleared hs_dev. A SYN is one outside IUCV_LISTEN; a full accept
  * queue is not tested here. A SYN|ACK or SYN|FIN is one outside IUCV_BOUND
- * or for a socket that sent no SYN.
+ * or for a socket that has no SYN out.
  * A FIN, data, SHT or WIN frame is one unless the socket is connected or a
  * recorded SYN|ACK is about to connect it. Data, SHT and WIN are strays too
  * once the peer's FIN is recorded: the socket stays IUCV_CONNECTED until
@@ -2743,6 +2743,14 @@ static void afiucv_hs_callback_txnotify(struct sock *sk, enum iucv_tx_notify n)
 		if (sk->sk_state == IUCV_CONNECTED) {
 			sk->sk_state = IUCV_DISCONN;
 			sk->sk_state_change(sk);
+		} else if ((n == TX_NOTIFY_UNREACHABLE ||
+			    n == TX_NOTIFY_DELAYED_UNREACHABLE) &&
+			   sk->sk_state == IUCV_BOUND) {
+			/* An IUCV_BOUND socket has sent nothing but its SYN.
+			 * Forget a SYN that is reported unreachable: the next
+			 * connect() sends another.
+			 */
+			WRITE_ONCE(iucv->syn_sent, false);
 		}
 		/* Counted when the device reported the frame as pending.
 		 * Taken down after the state change: a sender woken here

-- 
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755959;
	b=bdy/z4z3rZ9/5P08HrNC0hQgB3HbqDeZVnkJ3rmU77K9yCHdmBbi+ea4xf/NX2EDNgUj
	 H+LI1L+IjszaISzHmImO09RWTZkAOWT2ddpR+xbN+pm2+51vMF2kOMSrIYkRhTo0aVxu2
	 Y8mZ9QI4J38wpGLWahcjQ8t88rateMuld7YIVanwKfrOAbT/eklIIt8GyxBO+sbKVabDA
	 sh/hEH/L6DFeS9dk58kPs/Vlaq+VPIMbSmIOcjcNTtFtCT1Pv3p6R76R24OQVLowPhKKO
	 bctmhPh1z+fGk/oOGNwoczZimXk2vd7Ddlc6w0Ub3TDhXg1z8aiIBsYIztHvrUD2H8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5BLIIp0PbvNqcyGO+/m6boD43Yys7MjXJI31k8RlQnw=;
	b=ccGZ86lANi/HnIbSft/NvFxIBi2EuzQRSWGzGzsK7fl/h/To7ipM1prnPLOg62zmxz5j
	 oL2GpRuWR5olawxccAgf7adbjdClJ/s98gsIkAxfEs5yN+D72lLuZ+r/zrvqfdua8fpQb
	 AtmOTN7J+OrDi1IL+Hb1DO5CnM63Rg2ye59379yZVyMKXLbAkHa+RDyoUd47w7o1ZJFLu
	 K4iDJFKHIXubjHQTKVlv/wNYbDEPUXOOjN1TCXo+9PJIlzklhpaXCtSXFLY2oRPSr1BrR
	 FqCS9HhC8DYOoaGsW+rfNoLVStyX5Pw6CVI3IDiKcxh0VZnb7MmKfA0Rgnk9M/3ue3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow+CjUiE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B7C606A31A;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow+CjUiE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755958;
	b=1U28qTgoJM7MWnoNugYYMbcmdhL7QFpC7Q38uME27zmjFKzZ2QRqSnj22quXPxgte+CY
	 1Qvhxkr+kqjvrVmty1U3NAYHiMaO2wjXkYz4D5sd9b6hfyymoLDhDmbcNtAmX7dp5RKr6
	 NL5RWw+flVP4PqmF+pVlsnaUusbDeX5aU/t8mRhuvDyhH7qsP0Crny1u/tZPngG52d/v5
	 kAEXtG8Aau+oiGVkUSWtTxsyOdpTdqEUEwhy8oYagac/W5D6EqFeqWrM5DMNErA8bEp5s
	 Sk9pNyNdP4mT9O8RgBNlvYHWXM0qefHsNB2dWEnJGEhnAPf/yD0KPAzMncOGprc4KIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755958;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5BLIIp0PbvNqcyGO+/m6boD43Yys7MjXJI31k8RlQnw=;
	b=OfnLcs7Sh2lJjYnSvu9sv7ckjQ71ssLbpegLh7DwA7+NJSsUfDsBwKnZLlpPEKP2sQ1h
	 29bdp2oHo5RPD8C05y/xQEbsrCc5ELom4k9v/3VvHt/D2Ox3xgMdYe600+1RtCU7SfIK4
	 NV+vLEH4TCjzaUUBC19M3IDbPWJi4Vmg+2LTWAlAkuI0LN78Ku3KZrxnrO2AVhQl30gvq
	 fHL5HFmHtRDS0vQwu1dy0MlCfyJAFY3rFyDNw3K4G1R2k49AO6JT7hS+Bcetw4qCdir2v
	 cjsND6YPGvbey94qFFQP65GD2TR3/AgJhCdlg7oYl2TJkXqc21gIhXP0lfjbXgJ6oRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 229661F000DA;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755958;
	bh=5BLIIp0PbvNqcyGO+/m6boD43Yys7MjXJI31k8RlQnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ow+CjUiErMbST+u0ANDmJdQZF8AfWHVFGrogzvcGWlZZP3pxRXGgAUrSiMy/nQH3J
	 SmHxgHCa16LGLXqbCVVrJSm+o/IKecDYrhdUNM+oT0hDMWlRFNPipWYFYSmjLjhBhI
	 ZLOQQAe1ve3yPSEsDnljYEJzOFjkozmpVrzDPB7AOstUqSHTFvM3KxaBOhH3ZjQ3TM
	 YXXuvasa3xUTuFYsTS3J2IUTezt0G72hGXQPGQRHDDpyZ2GAGb/Xl22Inx0h8v441O
	 mP8EkbqnvTXpj2/rNOwd2Vee+JnnQcIYJElAR/xY1sqx/26WqHLjBM6U30RqkHJYF8
	 jKl+cwy0f6lOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A399655BC4;
	Sun, 20 Dec 2026 08:39:17 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:16 -0500
Subject: [PATCH RFC net v6 01/10] net/iucv: record that a HiperSockets
 socket sent its SYN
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-1-fdf21043a3b3@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=6054;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=1LEFn1rgP2+iktONZ2TH2EC6OTDRppwUR7Fbdas2Q8w=;
 b=jpkm0Lw0S0UVmCdYJRSIC1AU0IUM4hYVCramXjdz4VXyXzYC9yufoHmRzE6DD7/WKwIXuiewQ
 KNC6r7QPhgVAP/mYZyCpy0oLFbuYy8IKPox+Bbl4QWN2VfcksOoF5tL
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

A HiperSockets socket is IUCV_BOUND from bind() until the SYN|ACK
arrives. The sk_state is the same whether or not a SYN has already been
sent. This leads to the following problems:

- SO_MSGLIMIT is accepted after the SYN carried msglimit to the peer as
  the receive window, while recvmsg() counts the frames it reads against
  the new value. When the limit is lowered, a peer that keeps to its
  window has the socket closed on it once the receive buffer is full and
  frames wait in backlog_skb_q: WARN_ON(), -EFAULT, the rest of the
  stream lost. When it is raised far enough, no window update is sent
  and the peer's writer waits for one that only a data frame from us
  would carry.
- A later connect() sends another SYN: one restarted after a signal, or
  one that follows a non-blocking or timed-out connect(). The listener
  makes a second child with the same names.
- A SYN|ACK or SYN|FIN is accepted by a socket that sent no SYN.

Record that the SYN was handed to the device. From then on SO_MSGLIMIT
fails with -EINVAL, as on a connected socket, and connect() sends no
other SYN: it waits for the reply to the first, or fails with -EALREADY
if it names another peer. A SYN|ACK or SYN|FIN for a socket that sent no
SYN is dropped. A SYN that was not sent records nothing.

Fixes: 3881ac441f64 ("af_iucv: add HiperSockets transport")
Fixes: 800c5eb7b5eb ("af_iucv: change net_device handling for HS transport")
Suggested-by: Alexandra Winter <wintera@linux.ibm.com>
Cc: stable@vger.kernel.org # 6.18.x
Tested-by: Alexandra Winter <wintera@linux.ibm.com>
Tested-by: Hidayath Khan <hidayath@linux.ibm.com>
Reviewed-by: Alexandra Winter <wintera@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6: the first paragraph of the commit message is in Alexandra's words
[7]; no code change. Tested-by and Reviewed-by from Alexandra [7],
Tested-by from Hidayath [8].
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-1-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-1-f96c506447ce@proton.me/

Alexandra saw both SO_MSGLIMIT cases and the second SYN after a
non-blocking connect() go away with this patch [7]. On Hidayath's z/VM
guest, v5 had no -EFAULT and refused the option with the SYN still
unanswered in 128 of 130 cycles, while net-next returned -EFAULT in 472
of 535 [8]. v5's notes (link above) have the tests of this patch. Its
code is the same in v6, and v6 gives v5's result in v5's default, z/VM
and opt-in tests (cover letter).

What this patch costs, as in v5: a socket whose SYN got no reply cannot
connect again. 10/10 gives the retry back when the device reports the
SYN unreachable. A SYN that was delivered and not answered, or lost with
no report, still needs a new socket.

[n]: the references of the cover letter.
---
 include/net/iucv/af_iucv.h |  1 +
 net/iucv/af_iucv.c         | 30 +++++++++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/include/net/iucv/af_iucv.h b/include/net/iucv/af_iucv.h
index df85d19fbf84..ecddce19dcb2 100644
--- a/include/net/iucv/af_iucv.h
+++ b/include/net/iucv/af_iucv.h
@@ -130,6 +130,7 @@ struct iucv_sock {
 	u8			flags;
 	u16			msglimit;
 	u16			msglimit_peer;
+	bool			syn_sent;	/* HiperSockets: our SYN left */
 	atomic_t		skbs_in_xmit;
 	atomic_t		msg_sent;
 	atomic_t		msg_recv;
diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index ce13fe3c85b5..0c69fd661431 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -255,11 +255,17 @@ static int afiucv_hs_send(struct iucv_message *imsg, struct sock *sock,
 			phs_hdr->flags = phs_hdr->flags | AF_IUCV_FLAG_WIN;
 	}
 
+	/* Set before the transmit: the reply can be in before it returns */
+	if (flags == AF_IUCV_FLAG_SYN)
+		WRITE_ONCE(iucv->syn_sent, true);
+
 	atomic_inc(&iucv->skbs_in_xmit);
 	err = dev_queue_xmit(skb);
 	if (net_xmit_eval(err)) {
 		atomic_dec(&iucv->skbs_in_xmit);
 		atomic_add(confirm_recv, &iucv->msg_recv);
+		if (flags == AF_IUCV_FLAG_SYN)
+			WRITE_ONCE(iucv->syn_sent, false);
 	}
 	return net_xmit_eval(err);
 
@@ -770,6 +776,15 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 
 	lock_sock(sk);
 
+	/* A HiperSockets socket sends one SYN: wait for the reply to it */
+	if (iucv->syn_sent) {
+		err = 0;
+		if (memcmp(iucv->dst_user_id, sa->siucv_user_id, 8) ||
+		    memcmp(iucv->dst_name, sa->siucv_name, 8))
+			err = -EALREADY;
+		goto sent;
+	}
+
 	/* Set the destination information */
 	memcpy(iucv->dst_user_id, sa->siucv_user_id, 8);
 	memcpy(iucv->dst_name, sa->siucv_name, 8);
@@ -778,6 +793,7 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 		err = iucv_send_ctrl(sock->sk, AF_IUCV_FLAG_SYN);
 	else
 		err = afiucv_path_connect(sock, addr);
+sent:
 	if (err)
 		goto done;
 
@@ -1544,8 +1560,14 @@ static int iucv_sock_setsockopt(struct socket *sock, int level, int optname,
 		break;
 	case SO_MSGLIMIT:
 		switch (sk->sk_state) {
-		case IUCV_OPEN:
 		case IUCV_BOUND:
+			/* the SYN gave the peer msglimit as its window */
+			if (iucv->syn_sent) {
+				rc = -EINVAL;
+				break;
+			}
+			fallthrough;
+		case IUCV_OPEN:
 			if (val < 1 || val > U16_MAX)
 				rc = -EINVAL;
 			else
@@ -1947,7 +1969,8 @@ static int afiucv_hs_callback_synack(struct sock *sk, struct sk_buff *skb)
 {
 	struct iucv_sock *iucv = iucv_sk(sk);
 
-	if (!iucv || sk->sk_state != IUCV_BOUND) {
+	if (!iucv || sk->sk_state != IUCV_BOUND ||
+	    !READ_ONCE(iucv->syn_sent)) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}
@@ -1968,7 +1991,8 @@ static int afiucv_hs_callback_synfin(struct sock *sk, struct sk_buff *skb)
 {
 	struct iucv_sock *iucv = iucv_sk(sk);
 
-	if (!iucv || sk->sk_state != IUCV_BOUND) {
+	if (!iucv || sk->sk_state != IUCV_BOUND ||
+	    !READ_ONCE(iucv->syn_sent)) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}

-- 
2.56.1



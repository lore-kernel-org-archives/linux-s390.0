Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755962;
	b=I95J2VFMfRgGRHARTaZFayrYDKH31arfsjbC9CyKrf8DYyxtPe9hNwgxztOyheRm+JAF
	 zmScYqrLGdSsf21yAYslW9HQPMCfKGug0gnIDfxQuuyDm070L9gVI/KeDJp3g9vUapBqm
	 2v3iIIBtXozVp4vHRXfuNeLqFAM3tSgZj9tBKLSOwinzQa+PAN/3jUL7pwWp5KydxKVay
	 B985Z7RgNNK0JStALYORSHasKfpsUZ5CEBixSikpeopi7Ik2K1tp9ZbIcmMSAq/qALZN1
	 DegNa1RlW1UnSrEn/U3ZWjJ2pSC1Pz6RCLSM9QgaRofT+mgRsvaatp8jFvIQGFmxCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PNCJXf788s5VdSuTkUz64xPU1rePIdNEDCqJFKIExSQ=;
	b=Vc/4kNOPqQpqC7O3W87Cr4mWmOwnMLVUiygh+78ZSxDCXzg4xVJGTVkkrjrE5UshGrLA
	 8co42K1B+bCMENugTXdkW94bQaogN2KZdTOgg1M920+vD5X/7pvVCHLwxknn1e9tPLWQx
	 i5013KX8VmnT2gZPDzS0RbhA+p/7DxwDd/5i8GjdhkYd1igcnAjlIqFyhQ+YY2d0Koq/I
	 eu0bltqPAfGG4m07/NQEV3lvcRKdAqv0MycYk+ar4oAzibFSMXzymz/f/fUrxKFLNBEnv
	 2YpxeyLYNa8PpnreFnYCfkg0ZmDQodLsOHjO+Z9AsZZIm7TxJNNe2GnSQRGLhqmlSsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j84XN4e8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985AE60A2615;
	Sun, 20 Dec 2026 08:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j84XN4e8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755962;
	b=zSLjPV4jdfp0lQlccX4xNcGm3b+mZQfFKfzG92/CvgiFPb9HZxWM/2ZZi+hhqHi5Onn3
	 FOJV2MxhgusrAGAAwq0hex1x+rMt8nFKcp/uUy6AS+IyYz2QZ0s4GnvBjgjOzJycyGmzT
	 HnNvaSBErOvoM83vxstRyHhM3feVHTT1Cws3HWTu20/Ea15q0s3+xtYqHW8Sk+suaT31z
	 WUMIgUEmJIYOOIkRMyW2Snxr0WlN1yBR7CPqdvYuEVcnMhhCZTJdwTrpBGpBMiPkEv9M6
	 7na7QUhMFRI4FsbcPm1buBOF+rvsoQmuY1Jn1uqM8fdjt698oNQvzfnnGF2jek2K/iQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PNCJXf788s5VdSuTkUz64xPU1rePIdNEDCqJFKIExSQ=;
	b=nMOKR/HjBzMthTHqwysi3ecpUG73HZdd7I6IU7zaQnv62ObWyu8cghHHCkojM3eEuKDO
	 j1S/XKeszcWRh9kty9Wl08YMJsry4xTGZFqHdJHaeKUuMu/YHASDVsujTKcz7Z53YeZAo
	 Lpp52G7yh8DuBXCfE864/IgklYNf1oZ1tQ946+xf+ssVRoHZKnaLL8oKVIDvmfTdl5FRa
	 RIvfrwVR2cSiipS6xPbJ3+OiEIJF6tc6L4CrEa4PBa23eDnffE8mgnwXMrhpIX4+b1o4u
	 XQWXiuD2+i1EviKM0i3Emr6GSGKk0tmAGWSS7BxeVnONdxbAA2lBXgTtjpz96rt/OQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D3FD11F008B4;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755962;
	bh=PNCJXf788s5VdSuTkUz64xPU1rePIdNEDCqJFKIExSQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j84XN4e8nJQi2809o4+/Pxyt5DPi8cH1kRFVpx7cO2yVQ5wUfbkfQaEWWElbM3UL2
	 OqmLPtbIFIX2nHLsNZkQKGOwgAH6leRSNItorrke+sE771YFkerjKgAyfjIb++hnfz
	 WpF9WW6gw4e5XdiEFlqtjt/T4NKJ/oqmHkR5Gr9MJnIyEEddQk3D9yMqrL8Y43MmjY
	 fAO3vAQQMTsCzhdDcm97bu4AK0376OeTwFxG0lnQ3Wk8OnS74MkNPLc2FTecc6cwjq
	 3JKj3UJCQnlR1BLBaRJKwwHM5KKXkMZ+nUudmgKShaz6RPXvkNBX/MuVeZo3W3lO40
	 bh/anwy2932ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19E7055BDE;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:23 -0500
Subject: [PATCH RFC net v6 08/10] net/iucv: return EOF to a reader parked
 when the peer closes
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-8-fdf21043a3b3@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=6280;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=wUmuIDMyNauSdUQl97TDu6o3D8UmRxIWRTsfTLFdpMQ=;
 b=rNpukhoTe6gpOHfqvEQiBQm+L0T2edRRea1uOGtf/HYF0ZEYVY2qQvS96sJPSDgIFibo91z9D
 ide+dK3/Fh+Dwqxw7CGUvtqWJ0RkGsrtDEVBrEOBuDLybrGewVglgtK
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

A recvmsg() that starts after the peer closed returns 0, but one that
was already waiting returns -ENOTCONN: its wait ends on sk_state and
does not ask whether anything is left to read. In a z/VM guest over
HiperSockets, that was every parked reader, 13627 of 13627 on net-next
[1]. poll() does not report EPOLLRDHUP for the close either.

Return EOF from the wait too once the socket is IUCV_DISCONN with
nothing left to read, however it got there. Before that, read a frame
that was queued since the last look at the queue. EOF does not say that
all the peer sent was read: a severed z/VM path drops the messages not
yet received. Set RCV_SHUTDOWN where the HiperSockets FIN is applied, as
TCP does: poll() then reports EPOLLRDHUP and EPOLLRDNORM for the close,
and EPOLLHUP if the socket had shut down its own sending. The other ways
into IUCV_DISCONN still report none of the three.

Fixes: 561e036006dc ("[AF_IUCV]: Implementation of a skb backlog queue")
Fixes: 3881ac441f64 ("af_iucv: add HiperSockets transport")
Reported-by: Hidayath Khan <hidayath@linux.ibm.com>
Closes: https://lore.kernel.org/netdev/82691101-92d7-4838-b16e-2e41a83f65d0@linux.ibm.com/
Link: https://lore.kernel.org/netdev/51a4a40a-f34b-4d41-b049-69aa53f4dcf5@linux.ibm.com/ [1]
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6:
- a reader that finds the socket no longer connected first reads an skb
  that came in since its last look at the queue, then returns EOF or
  -ENOTCONN, as Hidayath asked [3]. v5 returned -ENOTCONN with that skb
  still queued; the AI review of v5 found the same
- the test is the one 4/10 now waits on, an skb the look did not see,
  not "queue not empty": a MSG_PEEK read skips a zero-length skb it has
  peeked, and "not empty" would keep such a read looping forever, with
  the socket owned [6]. So the EOF test no longer looks at the receive
  queue; it still asks for backlog_skb_q and message_q to be empty
- the commit message says so in one sentence, and is shorter: the list
  of the ways into IUCV_DISCONN is now below
- Hidayath's Tested-by is not carried, since the code changed
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-8-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-8-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-7-35677b68e697@proton.me/
AI review of v5 8/10: https://lore.kernel.org/all/sashiko-outbox-250969@kernel.org/

Tested on the emulated setup in the cover letter, with a test kernel
that holds the reader for 800 ms between its look at the queue and its
test of the state. During that hold the peer sends one byte, and then
the reader's interface goes down or, over z/VM, the peer severs the
path. v5 returns -ENOTCONN with the byte still queued, and the next two
reads return the byte and EOF. v6 returns the byte, then EOF. Without
the re-read, v6 returns EOF with the byte still queued. With no byte
sent, v5 and v6 both return EOF. This case was not run on net, since
the delay sits in a function the series adds; Link [1] of the commit
message has net's parked reader.

A MSG_PEEK read whose queue holds only the zero-length skb it has
peeked, on a socket that is then disconnected, with RCV_SHUTDOWN lost
as in the 4/10 notes: net and v5 return -ENOTCONN, and v6 returns EOF.
With the receive queue back in the EOF test, v6 returns -ENOTCONN. With
the re-read written as "queue not empty", the call does not come back,
not even for a signal.

A transmit error and the peer's FIN under a parked reader give EOF on
v6, as on v5 (cover letter). The FIN's wait ends on RCV_SHUTDOWN, which
this patch sets where the FIN is applied; a transmit error ends it on
the state.

By inspection, not tested for v6:
- a window update that could not be sent ends the wait with EOF as a
  transmit error does: the test is on sk_state alone
- the poll() events that the commit message gives for the FIN and for
  the other ways into IUCV_DISCONN. v5's notes have a test of them on v5
- the EOF window under "Still open" in the cover letter, which the AI
  review of v5 points at too

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 060d1be15205..60e3f73109f4 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -75,6 +75,8 @@ static void afiucv_hs_synfin(struct sock *sk)
 static void afiucv_hs_fin(struct sock *sk)
 {
 	sk->sk_state = IUCV_DISCONN;
+	/* as a TCP FIN: EOF for a reader, EPOLLRDHUP for poll() */
+	WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 	sk->sk_state_change(sk);
 }
 
@@ -1444,8 +1446,9 @@ static void iucv_process_message_q(struct sock *sk)
  * skb that it has peeked, and that skb stays queued.
  *
  * Context: Process context, socket lock held; sleeps with it released.
- * Return: the skb, or NULL with @err set. At RCV_SHUTDOWN the caller
- * returns EOF whatever @err is.
+ * Return: the skb, or NULL with @err set: 0 if the connection is gone with
+ * nothing left to read and the call could still wait. At RCV_SHUTDOWN the
+ * caller returns EOF whatever @err is.
  */
 static struct sk_buff *iucv_sock_recv_skb(struct sock *sk, int flags, int *err)
 {
@@ -1466,7 +1469,22 @@ static struct sk_buff *iucv_sock_recv_skb(struct sock *sk, int flags, int *err)
 		if (!timeo)
 			break;
 		if (sk->sk_state != IUCV_CONNECTED) {
-			*err = -ENOTCONN;
+			/* read first an skb that came in since the look above:
+			 * the state can change, with no socket lock, just after
+			 * a frame was queued
+			 */
+			if (READ_ONCE(queue->prev) != last)
+				continue;
+			/* disconnected and nothing this call can read (the
+			 * look skips a zero-length skb a MSG_PEEK read has
+			 * already returned): EOF
+			 */
+			if (sk->sk_state == IUCV_DISCONN &&
+			    skb_queue_empty(&iucv_sk(sk)->backlog_skb_q) &&
+			    list_empty(&iucv_sk(sk)->message_q.list))
+				*err = 0;
+			else
+				*err = -ENOTCONN;
 			break;
 		}
 		if (signal_pending(current)) {

-- 
2.56.1



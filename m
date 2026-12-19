Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797667940;
	b=v+BJ0DLkozFpzgdO0L/N9IyandrVKWOX7L4o9NamX9/b5lpd4J53dKRls3M2tUVzusFa
	 mtLGN72hFgvS0wQfHPunlzYOTleSPHKWig2anVuJpN705K5G0Jv2sBFKDFOeRjdhMgRlg
	 UVbI22LuJY+uSjoKP5s+JNedenGE564Duq//3I0RaEtYzdzQ9i3EUpGzovJHxhuYfxlqB
	 SQZELoYV8lkA0TFkWYunz807q4JAjzdc9go/ZGMIVW2X7EKmv2HLdrw7p924Olj4QX6wP
	 vIdUzdk8bb4N55zof1EFT9/LaCwtnUVeVxDl2G26iMYAm6pM/NvEUTi5vsTMzCYDBXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TvZmwPeimE668ikfbx96OJX4Cbj2SJIXQejMjnPFIbA=;
	b=kEeKz2zmmn5tQPMAN+kZ01avTdP5sf2QH7O1YM6I5vPkjJ8KKdEETZZZNmnXmZhebl81
	 wh9UXm9aF7H/3/Cdb+6xa4G84V7SCUYke3GuyhLZgx/qwwW9CZYcLrM9anWcYJ8fd38Wf
	 bLu2TrAxSu/KJuyZ8iJPet3+9fNH0Ybtle7UkTK6EJ8ItUynurkxROoKn5QFufsK6FTv0
	 a7XK3KDdxqclKnSyaVP55B1ACKRsg3Rc2i7cSXExpV1PIaDS6auxQ1oxKnmzzsXBPvkq3
	 6QfE+9E5M2fRjLI/o0m2uMdbpe/OO/7CqymUegLuZc3Cptrv2CQpcXHzKsCOfyj2oNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftHUJuub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC05C606A32F;
	Sat, 19 Dec 2026 08:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftHUJuub
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797667940;
	b=LmQQFXMrvUJG2ACOSRuuep5jzvo1qbHbBE5eT3MDXWUIei2r6ZjkrKVRYLLDRV1bicTn
	 RyJvYIZF6QtLH1/x2V3DM35PERWp+KD64pINCfQica+jd0F1K4y6qT1d1hQNGSNJJQxGa
	 jksQMXfWWBkJ0Qwyz2W6HP5AXeJQZh+DaV5dLcXYb0hrQmZvk7hyzEqdNJ6+PTlOcNcTv
	 /GVwGkB4z2P5KtTAfkc68RRKfKS2NqHD68KIj9fuGFWWEAZthk/vriLs+Bmg0dbjGlDlb
	 5RMT9R+kZ1fK61FT+UHg7DxeNTVBCMAqbgnQe1LA+HDb5Rvh8miVT2SQyZIORDKI+2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797667940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TvZmwPeimE668ikfbx96OJX4Cbj2SJIXQejMjnPFIbA=;
	b=YVQhYTI8GcKwFgf1HsKSC8WSoXJotbjUXd/Ccke+7kZuwsz6GOAPb2UNufZJ7zfw1AJx
	 dU/2VJfKCpT+LfzVqagkrMOLPwzcrkVlxmYnCpwBHjvo6nahB1VQ8vZZB3zlLw7q1hjPd
	 R0nuYppbC0sT5qO+D0TQKuA87z9h3dCHoap2s0NDxxl1pGVLITEQXjf+y6y0/Mx1e5/7Y
	 MLPAMAcALWSL/igOW/NFUogGGWeIVGx/vCpVQAVUHAc3KAVe2DnMmtnMjV1zzc/VUdK5O
	 P2zlbzyl1cEULAsXwOalk8Wu6AJvS6i875odTZVzumfkAup9CIai6H5L4Qoa6TKmQGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7DF981F000D9;
	Sat, 19 Dec 2026 08:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797667940;
	bh=TvZmwPeimE668ikfbx96OJX4Cbj2SJIXQejMjnPFIbA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ftHUJuub1DBdfKoMpbMJy4Wbt1z+x+Es3Z4WmFUaJII8x8/McG0PIjUfAQnAf4USr
	 GWLAvSK/CGFIC+Iu7f8mgj5iryWJcSPpidtx9fpyC4cO29qmBMBfZQXrP65Rj3we5s
	 lR0zkcLBjuNiOpVLhQYBYbW3FzutcqpX+rTAPz5+c7C2couhygmFVYiMGW3FRVQqgm
	 L1HfBRaG+3yE0em+OMMi9TBpnw7Ujw4L/nHJEz0FRxFESkVYTw7xX4pxSb6Ljm/zLe
	 p3QUpYHEpHyERz5QsKZ8Ua9tqcPwBeooglgi+gOTU9p+XGOxbw7mLLgm/AGWVAcdK4
	 T5wGYZUxLo6Lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF36955758;
	Sat, 19 Dec 2026 08:12:18 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 03:12:19 -0500
Subject: [PATCH net v2] net/iucv: reconcile the socket state when connect()
 severs the path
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
Message-Id: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCQAwAf6XkbCANu334K+LBpmkbD2vZVBFK/
 91VjzMws4NrNnU4VztkfZnbIxXgUwWy3NKsaGNhYOKm5rrHIeBoviJLpK6NAUWEQkdKsZ+gZGv
 Wyd6/5QWSbnD9S38Od5XtO4Pj+ABiAa67eQAAAA==
X-Change-ID: 20261219-b4-disp-2c508754-ccc0480e059f
To: Jakub Kicinski <kuba@kernel.org>, 
 Alexandra Winter <wintera@linux.ibm.com>, 
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hidayath Khan <hidayath@linux.ibm.com>
Cc: netdev@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, 
 linux-s390@vger.kernel.org, Simon Horman <horms@kernel.org>, 
 Thorsten Winkler <twinkler@linux.ibm.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797667938; l=4180;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=dU2b7mxJzHxxefPTkSlRZ/zxknLT7uD+/wyEhD6REE4=;
 b=Cx8P3z/ItrBRfzqdZ0dIFHC8GCrl5MAid4Gp7J6Jmx4ltrLIJe/NLJ9ARvPMRsCAwqhWgEo7o
 9D6GIJAccWjC6uPvrQCX0OUePQ5+v/FZEaDKfQ1qtxSeaHqJ30Z4C2j
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

A connack can land between iucv_sock_wait() returning an error and the
sever at the end of iucv_sock_connect(): iucv_callback_connack() writes
IUCV_CONNECTED from the iucv tasklet with no socket lock, and
lock_sock() does not exclude it. The sever clears iucv->path and leaves
the state, so connect() fails on a socket still claiming a connection
it no longer has. A later sendmsg() or poll() reads iucv->path->msglim
through the NULL pointer in iucv_below_msglim(). The sever runs on
every failed classic connect that set up a path, O_NONBLOCK included.

Reconcile the state only if it is IUCV_CONNECTED after the sever, so
an ordinary failed connect still returns the socket to its pre-connect
state. Once the sever has returned, the iucv tasklet runs no callback
for the path: iucv_path_sever() takes it out of iucv_path_table[] under
iucv_table_lock, which iucv_tasklet_fn() holds across dispatch.

Fixes: 18becbc5479f ("af_iucv: avoid left over IUCV connections from failing connects")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v2: commit message only. The sentence on the sever is limited to the
iucv tasklet's callbacks (AI review of v1 [1]), poll() is named, and
the sever is said to run only on a failed connect that set up a path.
v1: https://lore.kernel.org/all/20260815-b4-disp-e1faf4b7-v1-1-2a8a143a0055@proton.me/

Run on s390x under QEMU TCG (two vCPUs, -icount) with a model of the
z/VM side of IUCV and two emulated HiperSockets devices, not on z/VM
or hardware. Kernels: net at 9287b6bb221d with and without this patch,
KASAN and lockdep on; neither reported anything. For the cases below,
both carry test-only delays that open each window every time, and
test-only prints.

I made connect() fail with the connack in the window four ways, two
boots per kernel: O_NONBLOCK, a signal, SO_SNDTIMEO, and O_NONBLOCK with
the connack held in the iucv tasklet. Without the patch, each left the
socket IUCV_CONNECTED with iucv->path NULL. poll() and send() then read
msglim through NULL; here that lands in lowcore and does not fault.
shutdown(SHUT_WR) read the path id the same way and sent an IUCV SEND on
path 0. No path 0 was open, so CP answered rc 1. With the patch the
socket was IUCV_DISCONN, with no read through NULL and no SEND. With the
connack held, the sever waited for the callback, which set
IUCV_CONNECTED before the sever returned. No callback ran for the path
after that. An ordinary failed connect() ended IUCV_BOUND on both.

A SYN|ACK aimed at a bound classic socket left it IUCV_BOUND with and
without this patch, one boot each: since 80230a18c164, the lookup in
afiucv_hs_rcv() skips it. With that commit's check taken out, the same
frame made it IUCV_CONNECTED with no path. Without the test-only
changes, my 17 other tests of the z/VM transport end the same on both.

No NULL check of iucv->path is added: by inspection, a reader can still
load the path before a sever clears it and use it after the free; a
check would not stop that.

[1] https://lore.kernel.org/all/20260820193752.1074271-2-kuba@kernel.org/
---
 net/iucv/af_iucv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index ce13fe3c85b5..654056c6a05c 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -789,8 +789,16 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 	if (sk->sk_state == IUCV_DISCONN || sk->sk_state == IUCV_CLOSED)
 		err = -ECONNREFUSED;
 
-	if (err && iucv->transport == AF_IUCV_TRANS_IUCV)
+	if (err && iucv->transport == AF_IUCV_TRANS_IUCV) {
 		iucv_sever_path(sk, 0);
+		/* A connack may have landed while the wait was unwinding; the
+		 * path is gone, so the socket must not still claim it.
+		 */
+		if (sk->sk_state == IUCV_CONNECTED) {
+			sk->sk_state = IUCV_DISCONN;
+			sk->sk_state_change(sk);
+		}
+	}
 
 done:
 	release_sock(sk);

---
base-commit: 9287b6bb221d039c444faf4176187fcbf09e8bf8
change-id: 20261219-b4-disp-2c508754-ccc0480e059f

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>



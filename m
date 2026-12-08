Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727545;
	b=Lrd5GogELIk4vzeoXanNkENRT1Tq0i9PuxW0TLj+1Tj6xNcgdLVqLwxIpezpQHiHEj5p
	 FiqK2uG2+vEqrnPRp6grV4WJo7FO+7jsaCZr+kXgTnPPeMFXtyOrznCVQ9N+PGUGveGLP
	 OekU7sO8J1Qs5J90N96kjS7a9lZ2J2Y0KaOVtwBGTF+yQV9JGViJY4uuL1fnm4P8O8hUf
	 jk3NhPFkRKqVbQURYGyRH0CBF6uJ3AmaURnDtVtyQq2XxH9tf4Mjh6TyUGTjHQR77Ck4i
	 u1W35LCTd6ZSwSnLTVJjr81FwvGH1pQEiB4ym4Sskgfpu/PoShg0wKSgYDtAW3Z49ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yH4IHk9UrjjMrz3t2j6xaSNUpJ7nS12E/0H6sNTXMTc=;
	b=CxZEnkRt29/QDHYFTrfDp9Q6M69LsK8Th48j20QZbsJBk4sADxK3LrKfuiRVBm/eqruy
	 sd9pxsLkMj2y8OZuI0xQA/BT3BRv+657ak1VX2uWm3QQ47nnDPAsjVbLqnIcywerKvGL3
	 TIp1jyICCikFH+KFVFavHjDp8a/5VwQcJcX8/nWnomYf0V5figVdx2nNOLGg7BI1uOf/Z
	 L0djGCCBxL4sG7/D+l041FSktHsR5miWcrEguCu+o7pdfF2ZKK/Jr9HaxukpxOmBNWoRF
	 3uRUgbj98soxkT0nrU8FlOAweuosztJrAb0uZtx4l6ETdVBIb1yekz5lnbPzj3XNHgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmNH0DFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9D1606A31D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 10:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmNH0DFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7EE1F0092B;
	Tue,  8 Dec 2026 10:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727545;
	bh=yH4IHk9UrjjMrz3t2j6xaSNUpJ7nS12E/0H6sNTXMTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EmNH0DFGbpIbYiM4MbksVgJv4mW6hwwDUVapG6XBoLCW0WPKnFklpCA5xGirmi7PI
	 UFH6eROavV1yUDp4VRiwmCBhYgkz1HX9xpyvigOyLt3zUMFOK4tBQam3lD3gzEgcWt
	 3NJ+6a6rvZx9ZmutqslExasTIg1m0W0bpKVYL0ZdsQlAi5RhUcCIwB6fqM3DZc6IM5
	 ZpkyxcIKZ9Rbqb96AEcZmwqIuzFNPh9dr06pTJ7orShY2Y2H5PAol0S8+cBaM/K1pX
	 ptLUqsJjaVg4HL/XZF7R743MYjYIA679MTIie6uth5B50dDq1lzjXJnBLGQK/n8CIU
	 OZNBamlsHAQ6g==
Message-ID: <sashiko-outbox-256244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] s390/vfio-ap: Prevent passing unreset queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208103550.408508-2-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-2-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:59:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/vfio-ap: vfio_ap_mdev_probe_queue() marks unreset queues
  passable
--

commit 44709d1c3f360eed8a3bd55da732ccf2868fc6de
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: Prevent passing unreset queues

This commit saves failing TAPQ statuses in apq_reset_check(), returns -ENOD=
EV
for deconfigured and checkstopped queues in apq_status_check(), and restric=
ts
_queue_passable() to AP_RESPONSE_NORMAL.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index 373ce574c4319..10430b9446dbb 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -694,8 +694,6 @@ static bool _queue_passable(struct vfio_ap_queue *q)
> =20
>  	switch (q->reset_status.response_code) {
>  	case AP_RESPONSE_NORMAL:
> -	case AP_RESPONSE_DECONFIGURED:
> -	case AP_RESPONSE_CHECKSTOPPED:
>  		return true;
>  	default:
>  		return false;

[Severity: Medium]
Does relying on q->reset_status in _queue_passable() still allow unreset,
deconfigured, or checkstopped queues to be passed to a guest?
vfio_ap_mdev_probe_queue() runs memset(&q->reset_status, 0, ...), setting
response_code to AP_RESPONSE_NORMAL without confirming a reset.

If a queue that failed reset is unbound and rebound,
vfio_ap_mdev_remove_queue() frees q and discards the failed status, and
ap_queue_remove() issues an unchecked ap_zapq() without TAPQ confirmation.
Rebinding then zeros q->reset_status and passes the unreset queue to a gues=
t.

Newly probed deconfigured or checkstopped queues from ap_scan_domains(), and
queues moved from zcrypt via apmask/aqmask, also start with a zeroed
q->reset_status without confirmed zeroization.

Queues that become deconfigured or checkstopped after an earlier reset also
keep a stale AP_RESPONSE_NORMAL, since ap_scan_domains() updates aq->config
and aq->chkstop in place without notifying vfio_ap.

Should vfio_ap_mdev_probe_queue() reset and verify the queue, recording the
actual reset_status, before linking and filtering it?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103550.4085=
08-1-jjherne@linux.ibm.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727218;
	b=IVs4yL7753Iq1lHvB1QMlEkf6G5UucHv31hDNntvo7g/HFikZIUpokaEMjf+GjiC0NJg
	 +M+an3ReE+ch3TKha0sKwbUiOE+sa567Wsz1aREEg3NJNtoZ9EfuUBJeNfMIHYOz3nkkg
	 QMZWu5lCdmqseaQMM2lpNttII/SOjV6VXK8yXfS58t9Jh4p98h/KSApvLTVp+on/YbawZ
	 gfDhKzgGUSfzjUIkGnUEZ/4pAzCgkDv/ZOVwjCBqAIetlUbskDsRPxFYfQGNWImA5US+f
	 /4qwwAQLogWLOzXzXECsIBF4mVXaqcbxmsmObPM7a6+qLutmX/v82lNW/WaJF0A9jVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YaB7p7zqGsjDx30WMLT1q8eQz0wHsY4IqG9ZgpGKPAw=;
	b=3fmKm/XhIx5pcfzpIoL8jO+Lf9AzpdAicckp6vLnIAiZZFqHU+cVRzjC/2BdsZKPBDxZ
	 5+y92zk4p3W+Wx6SNqCM9pq6wWtxS3Z6+LFl/1tYVEY/wguJX8GAeHYaVATRmppGOV8yu
	 BWEokt/lW9L4q/03FoELQ5A3SH5gAlSa/TqxOWW3GUzWXZNJJyYyyT38sISJsA9/A0DG3
	 dmOY8tA9nXHscvygCBmfk2bR2Jl1LSerMosnjwu+2xBQ2Dms2WtPVBFfxOsgvzzG3KlLu
	 5CQYtzl/g77RfA0F7/GDYkGcevMIlrgqTWwvF2YMweYLhGP0kfpbGQ6f6brurIUMTDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyuovH23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9959A606A335
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 10:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyuovH23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34301F00936;
	Tue,  8 Dec 2026 10:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727218;
	bh=YaB7p7zqGsjDx30WMLT1q8eQz0wHsY4IqG9ZgpGKPAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gyuovH23iWWIOxDfmzkYSmgWA5E+y82nYvjqSWvnFAuVpXltl6QWH0xt4KxeW0Hy4
	 ug8hmrLPk6UilJaOW5ULZO2bCSVf30S/G8GWJcsOKl1AIhwn9TO6pk+nxA2Qt1oyqd
	 KFMmcDOY7vrSyekKFiVSsVUqT8ZrduVaklyp3P/mg/EMEBTcS2+mXbL9cO8TSD7MB9
	 s6ceSNk0gSC9FcpPBFslqb2eTBsaN0iLLT6A6X8vBmp+gq3kwffSOZ6gTG8+RXw4G7
	 j2HDKDM4hn7TSGh/r3r0GPIlqGJlbeNPt2pkNav2awJnQjjAx3DtgWmTVFlPKQulCt
	 2EYngbtmGKh0A==
Message-ID: <sashiko-outbox-256235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208103550.408508-4-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-4-jjherne@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 10:53:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue may
  still use it
--

commit b06fad3b25823dc574323d3b50297d1e0ddad8a8
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: bound the wait for queue reset verification

This commit adds a 2-second timeout to apq_reset_check() so that queue
reset verification stops polling instead of hanging indefinitely.  On
timeout it leaves AQIC resources allocated and records a non-zero reset
status so the queue is not passed through.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index dfb3928d4dc2b..39bf15480437a 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -1982,6 +1983,20 @@ static void apq_reset_check(struct work_struct *re=
set_work)
>  	q =3D container_of(reset_work, struct vfio_ap_queue, reset_work);
>  	memcpy(&status, &q->reset_status, sizeof(status));
>  	while (true) {
> +		if (elapsed >=3D VFIOAP_RESET_TIMEOUT) {
> +			/*
> +			 * Reset timed out. The queue could still be active so
> +			 * leak AQIC resources rather than risk wild DMA write.
> +			 */
> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB =
page to prevent host crash\n",
> +					    AP_QID_CARD(q->apqn),
> +					    AP_QID_QUEUE(q->apqn));
> +			memcpy(&q->reset_status, &status, sizeof(status));
> +			if (!q->reset_status.response_code)
> +				/* Record BUSY status so queue is not passable. */
> +				q->reset_status.response_code =3D AP_RESPONSE_BUSY;
> +			return;
> +		}
>  		msleep(AP_RESET_INTERVAL);
>  		elapsed +=3D AP_RESET_INTERVAL;
>  		status =3D ap_tapq(q->apqn, NULL);

[Severity: High]
Can returning on timeout allow kvm->arch.sie_page2 to be freed while the
unreset AP queue hardware still references its GISA?

vfio_ap_irq_enable() programs ap_aqic() with both the NIB page and the
physical address of &kvm->arch.sie_page2->gisa.  When apq_reset_check()
times out during VM teardown, vfio_ap_mdev_unset_kvm() ignores the error
from vfio_ap_mdev_reset_queues() and detaches KVM.

kvm_arch_destroy_vm() then frees kvm->arch.sie_page2 while the queue may
still be active.  A later interrupt can DMA-write into the reused host
page, or link it onto the GIB alert list where process_gib_alert_list()
dereferences container_of(gisa, struct sie_page2, gisa)->kvm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103550.4085=
08-1-jjherne@linux.ibm.com?part=3D3

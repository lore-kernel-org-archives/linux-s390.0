Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017495;
	b=mXDJHagFeblPxcv0xJrqDtcV7B7IwZRRvNit56u/1IeEsXHPImTTeLxJeW4FwH6XuqGK
	 L8LcWtHgS2OQ78ohMdb5b9M2OuUWXHE5+V7UVcAqKNdOv7Nig1BY2Rdtgo8KCW1QA2NfN
	 F9FgnRdB0qh/y4bpFDRFfFNC/ljfeo/LOn0Q2i0spwhyT8jdOnhU2JtrwOD+es1mVYYVo
	 +7ZBFNwnejWtIzlurP13+NsRIDBdYHceY5CYYUCnspXhduS7S0jk63588toYnGr81moU0
	 NbxRGC12YmcFJdTi0yQ8txb1JHIZBnbn0ZGj/jOEtCmNC/Lg2RoVAPZ/X1fbgN4fUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BG/hUuCwaPuI6QM1FMUVrjniuXx3DxrP4YYXL+BcR1E=;
	b=PVnM2iH3hsI6w9rDqqkBvhM0WRDhBlZrfqWYlW41flmqz61sNlVJZxWZ904pdIjyjAM8
	 usTq98pBW453Wf9K175pYm95w/pxJj+k8Nay9kbkOrMRSL2YXVBVxaMNT3+w81ZwXLfWs
	 sAMTaE9nR4DNw4KvGISvmQI35aG4yxELbd38B7+xvWNBmyi9eHnVZJnn3efLVno32T28+
	 bakUahI+VLaJQBMZQ4OUWzTVgGBnm7siDmrVVDrZFKPiaqiL3KBko1mmQwx2U0WjksLau
	 onpcoNg3YLIpBxiF91VNLOcPyeIi2kN+jMf+monVXjaMq6w2mRiKgnwIDSN+ClFW4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJflo5bG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E19606A688
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 19:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJflo5bG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A090F1F01574;
	Fri, 11 Dec 2026 19:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017494;
	bh=BG/hUuCwaPuI6QM1FMUVrjniuXx3DxrP4YYXL+BcR1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UJflo5bGYdnxFZqiVOLroq7NwQrG++p4J71gPzbdbmC86uwWfkkCpd6lQiKUSq/s6
	 MhtDnYozL2HdHauZOyfEHakZrIlZX77z8A47Ll+0n+L4X8zRMc32jY7ExlL9iTolKR
	 yp1yY+2sigtXcEguH2KYW6L66vX5vwssP1aGWVVzRIvg8s84HiQIlQDjXFLNV6sJnG
	 RgJFN3Yg7tBCAK/gpJqqRFwofSdcvOmWrUfCGhyEIqZXrI/WywWu0mB653NdfK6IOV
	 7L8bPrpKti/vKUVKj7wwr/tNAYNYzbdi4v7wLtiE0V3r9xO7SiVQwVanWgWI5xVFO8
	 DklzXlSOM1DgA==
Message-ID: <sashiko-outbox-264413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211183954.526982-4-jjherne@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-4-jjherne@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 19:31:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue may
  still reference it
- [Medium] s390/vfio-ap: apq_reset_check() overwrites failed retried
  ZAPQ with NORMAL
--

commit 38248c6e2c48304369e45fbc0e9dc274b6758226
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: bound the wait for queue reset verification

This commit adds a 2-second timeout to apq_reset_check() so queue reset
verification does not spin indefinitely, leaving AQIC resources leaked and
recording a non-zero status on timeout.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index dfb3928d4dc2b..14c2d630d5930 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -2002,6 +2003,30 @@ static void apq_reset_check(struct work_struct *re=
set_work)
>  			vfio_ap_free_aqic_resources(q);
>  			return;
>  		}
> +		if (ret =3D=3D 0 &&
> +		    q->reset_status.response_code !=3D AP_RESPONSE_RESET_IN_PROGRESS &&
> +		    q->reset_status.response_code !=3D AP_RESPONSE_BUSY &&
> +		    q->reset_status.response_code !=3D AP_RESPONSE_STATE_CHANGE_IN_PRO=
GRESS) {
> +			/* Tapq rc is 0, and the last zapq was accepted. */
> +			memcpy(&q->reset_status, &status, sizeof(status));
> +			if (q->saved_isc !=3D VFIO_AP_ISC_INVALID)
> +				vfio_ap_free_aqic_resources(q);
> +			return;
> +		}

[Severity: Medium]
Can this overwrite a failed retried ap_zapq() status with AP_RESPONSE_NORMAL
and treat an unzeroized queue as reset?

The retried ap_zapq(q->apqn, 0) at the bottom of apq_reset_check() stores
its raw status in q->reset_status without validation.  If it fails with a
code outside the three excluded above (such as AP_RESPONSE_DECONFIGURED)
and the next ap_tapq() returns AP_RESPONSE_NORMAL, this branch matches.

Previously, breaking out preserved the non-zero ZAPQ error so the queue
stayed non-passable and callers returned -EIO.  Now the memcpy() overwrites
q->reset_status with AP_RESPONSE_NORMAL, frees AQIC resources, and leaves
the unzeroized queue passable to a guest.

Checking q->reset_status.response_code =3D=3D AP_RESPONSE_NORMAL and valida=
ting
the retried ap_zapq() status would prevent this.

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

[Severity: High]
Does timing out here allow kvm->arch.sie_page2 to be freed while the
unreset AP queue still holds the physical address of its GISA?

In vfio_ap_irq_enable(), ap_aqic() programs both h_nib and aqic_gisa.gisa
(from &kvm->arch.sie_page2->gisa).  On timeout, vfio_ap_mdev_unset_kvm()
ignores the -EIO from vfio_ap_mdev_reset_queues(), clears matrix_mdev->kvm,
and lets kvm_arch_destroy_vm() unconditionally kfree(kvm->arch.sie_page2).

A later interrupt from the active queue can DMA into that freed and reused
host page.  If reused memory matches at the GISA IAM offset, hardware can
link it onto the GIB alert list where process_gib_alert_list() dereferences
container_of(gisa, struct sie_page2, gisa)->kvm.

This also contradicts the commit message's claim that resources are never
freed for a queue whose reset is unconfirmed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183954.5269=
82-1-jjherne@linux.ibm.com?part=3D3

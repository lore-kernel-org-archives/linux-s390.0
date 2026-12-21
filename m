Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863229;
	b=KZjnkz3xKdPrkFJJ3Y/VhJlQKgBOK1tFXWnzz9XEG/dQHfLCGEbrgiovcFzX55JGmVL0
	 s9WluOk4t90N3W2kk9WMCCJaPryTt1aPrGtVWtlBUSF3GZCZvw1q0GhXkAEbxizl6RI22
	 FAUZYrIEqZAJOZc01SZBghnYeNU+1TCIh/bjPP3NJpsp6sL3aDWQQ5YdCu2q9oKtr+jE1
	 HVnkE3Lxx+zJEDXUPZ+wOslf9NOm3hJAZlKLspB/9erwIBlN80zzP/+ZxPs6ovgbqjyPf
	 3ZNSjwCPQA3m7TsJnTA5c7p2U0EMuYGuwUdMQvHhkGBcpqzvXqcgn7tjBF24+r/pPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3oQ6npDCtg8ySV7jnkxgbAAjce0+ZbVvJ0Dzr8DLlUA=;
	b=IszspNoSTJ0NZtZtl/LA+seIvXmLaV6pJaSGnbyFdnsUHZDRXXHUKYuCJAu0HuCOw3Zp
	 AT9xjstv7i5N+3ObhQYQ917gpbA3ImwBucOAEJccKR8EKFRQlKcxgrYLGOm3LOiWCQ448
	 uAlTf7E0UxJFtpSCd6JZkmX2/3zPrQnRwS7rPIILwJaPT+cRd0UlyUJaqeFds6hFkE87i
	 k42nQKTSie+OGwXvE1z2ajYMD5yHYCkWb7YKg8WbMcBaDaRb+/ha9uHzpnVph9j6KOOZd
	 gonOKKfYFghY1Max75DhUXp50lPlJ5tLI+TRoSGcjCO9sUWbQSpiZX68trgFHnrnDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQOfspf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01C2606A33D
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 14:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQOfspf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9BD1F000DD;
	Mon, 21 Dec 2026 14:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863228;
	bh=3oQ6npDCtg8ySV7jnkxgbAAjce0+ZbVvJ0Dzr8DLlUA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQOfspf05y2h73DbRrJ7W/WmTSEcTve7iXc+a9TiYYs2t9rM3UN2AvVgLByZk5plK
	 T87PdatNuDgKTptmbVgsuSbSjwvqylVPTyC0MxDO7fdtsfWvqsm1VVCelvA3R3lmJw
	 105rNlCz36kC+H7tucIfpCvrKJvxacJlkiEkt6vP/L92uYtu07HoPMGSOyW4oNXr62
	 iGkkTPN8Sdi/8RGCFeWxRFAjXiy4dMSlJKRqsZs5t+tYX8TlmIeFZwUKg3nw1zPvnm
	 /tpHNLZtU5Umcl6RkTqXYJrP4rB0aok6R+pduK6uzoEivdpfFd/kifVVXdFAdmEnTs
	 /wxCnuoaPhK8Q==
Message-ID: <sashiko-outbox-281801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221141358.48320-4-jjherne@linux.ibm.com>
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
 <20261221141358.48320-4-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:27:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue may
  still reference it
--

commit 3465f132e1a2afcfb2567e359c25053973cec92b
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: bound the wait for queue reset verification

This commit adds a 2-second timeout to apq_reset_check() so queue reset
verification does not spin indefinitely, leaving AQIC resources allocated
and recording a non-zero reset status on timeout.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index dfb3928d4dc2b..f4cd58be03687 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -2002,6 +2035,28 @@ static void apq_reset_check(struct work_struct *re=
set_work)
>  			vfio_ap_free_aqic_resources(q);
>  			return;
>  		}
> +		if (ret =3D=3D 0 &&
> +		    q->reset_status.response_code =3D=3D AP_RESPONSE_NORMAL) {
> +			/* Tapq rc is 0, and the last zapq was accepted. */
> +			memcpy(&q->reset_status, &status, sizeof(status));
> +			if (q->saved_isc !=3D VFIO_AP_ISC_INVALID)
> +				vfio_ap_free_aqic_resources(q);
> +			return;
> +		}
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
Can returning early on timeout allow kvm->arch.sie_page2 to be freed while
the AP queue hardware still references its GISA?

vfio_ap_irq_enable() programs both the guest NIB page (h_nib) and
&kvm->arch.sie_page2->gisa into the queue via ap_aqic().  Leaving AQIC
resources allocated keeps the NIB page pinned, but nothing keeps
sie_page2 alive.

During VM teardown, vfio_ap_mdev_unset_kvm() ignores the -EIO return from
vfio_ap_mdev_reset_queues() and detaches KVM, so kvm_arch_destroy_vm()
calls kfree(kvm->arch.sie_page2) while the queue may still hold its
physical address.

If that queue later raises an interrupt, hardware writes to the freed and
reused host kernel page (DMA use-after-free) and can link it onto the GIB
alert list, where process_gib_alert_list() dereferences
container_of(gisa, struct sie_page2, gisa)->kvm from reused memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221141358.4832=
0-1-jjherne@linux.ibm.com?part=3D3

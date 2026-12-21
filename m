Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886203;
	b=1EjPCIDaBl1v5c6Qr/X2xiakHiUYcLW9B6DhdGepEDe0joPpngawuinXagNnyhgmtSWk
	 g//1rrGwqfFeCF982yjoUZn5mU63xFp5H+L2Esf5ErQ47mDT1RNP/+a4qMx3lH1buWUfU
	 k7aPiJwgF1xbY3O+WVgGdWpcdo0BUo0XsYYMtD79i28VgfHFKKiBIqUpaNhDVsf8ms+mm
	 qGWmJEgqjrysTvJ2KqFhQk9mOE2OVf7132jFVO41Le1amxwIrT//ogNcbq/BG/tCPpvuF
	 PzRuG0dvnQmJUCoJEFI8AeO07B4riVvj3efi6bFOiaQVQ9i1oKF/pHzEgLB5TU/JtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C1M/dUG1Ei2VJMg5zuL7Q/UvSicH1qLvft9eO+lWN1g=;
	b=u4+DPdTp3wxZtn0bGb32HkP2un3/5JvBb9NncKXP6W0y+8LK2uxFwUGFRI02pPiodYdj
	 lx9TKouFxq4hsTjwvlPV4xokYq2QGyse32U9l86I/85DskFfHqRJwvEo+jPfRV4uE9TUl
	 EI1WDovfSQdUDkw9cuX5ya+En8lntGKDiPzr+N3+v45QQSNGarAB+9cfbh/7Vn77RHQCN
	 rjNVpnVxt9DjfVqVg82AG+xjeldtCRlF7MhItRr+2LfqnswjdobeUn0ygt/02Ya+wO5XE
	 o5jzmHdCafiaFhaBl7okJXtR8cOr9apwlC5Cqr0hIX8V5ARXZ2VF4Dd/RSmdVZbd2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im0heb3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD12606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 20:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im0heb3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B50F1F000DB;
	Mon, 21 Dec 2026 20:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886202;
	bh=C1M/dUG1Ei2VJMg5zuL7Q/UvSicH1qLvft9eO+lWN1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Im0heb3T7ucugO5aXrfTxcKW4JTw+kFB1ln4d/+PI39Y0CIFrsb2I+Gg8qWVFhtkJ
	 C+owE2K3PZN8VrvNay1Kkx6pn4yP9kyo+ZF6b/sH5A2yNWrm6XHd7T3UfKzdVzkQXg
	 7pdm45PzPCU2bsUt7JymjJU2apj4XtzAoxtdu0xB1CXMGl8oJ57VrY4a+s9AzLXkqb
	 pa9yi9rIlXCebxdQH1EP3bjcGc9l/4tfHzTYWsvoAh9PdrVzjO4EtME1iFHT5CW22R
	 QiJ2+DWP7lyQIj4Ib0BAb4h4BB9i5NHRxvvg7OJ9qlcXp86Ef4eBw8EtC3j3jIXEaf
	 LlBBwolAUeaUA==
Message-ID: <sashiko-outbox-283302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221195330.160808-4-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-4-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 20:50:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue may
  still reference it
--

commit f1b90bf3ca81b786659456987a1674d601d8a48a
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: bound the wait for queue reset verification

This commit adds a 2-second timeout to apq_reset_check() so queue reset
verification stops polling when a reset does not complete, leaving AQIC
resources allocated and marking the queue non-passable.  It also factors
ZAPQ status handling into a vfio_ap_zapq_status_check() helper.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index dfb3928d4dc2b..d514e1ea0cdc5 100644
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
Can giving up on reset verification here leave the unreset AP queue
referencing a freed GISA page?

In vfio_ap_irq_enable(), ap_aqic() programs both the NIB page and the
host physical address of &kvm->arch.sie_page2->gisa into the queue.
When a reset times out during teardown, vfio_ap_mdev_unset_kvm() ignores
the -EIO return and lets kvm_arch_destroy_vm() free kvm->arch.sie_page2.

If the still-active queue later delivers an interrupt, hardware writes
into that freed host kernel page (DMA use-after-free).  If reused memory
has matching bits at the GISA IAM offset, it can be linked onto the GIB
alert list, where process_gib_alert_list() reads ->kvm from reused memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221195330.1608=
08-1-jjherne@linux.ibm.com?part=3D3

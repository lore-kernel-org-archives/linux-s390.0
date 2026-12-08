Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727746;
	b=t6dravQ9c3owofa7cpbO9CESoNWPdSU7l55JfM6lUTD39sDpSerXs5ebsyX5CKwGu+8E
	 aGTtScWiYOPJOKnkeFKd5hEPU4bovdW08WSJzigKp6Kly9gDKBpe1ILdGfhKcc4VyhDY0
	 R4451nevJEzTV1yvaSl16ZHHj4V/4BMZe2IVxbPSe+KPShKpEKmkRHAhFQI9pNq89uB00
	 XMKEYX4JJJBpNRedWa7uCUpHcPA+6AHc/tO5xYoKRkpHZdn8YIgiC+0X8iEqF+Gblqcd1
	 EJnlaeMLMQ61iOtNbuFgqnvf8J7TXYCNNJaGpkdSbQUbjCrhWjY9Mt9xPZH/MnnpJRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AabiEPiK0a1pCqIpelBDi5A/KccnF3Upee4yajV+M48=;
	b=PGyFM2zuGaYiqKiy736V4sH9fahZT+rvgPUuFBxfTC0WG7dfKN/a4OmYGI6oQoAA6gyK
	 pUr75Hkon92p7wIzNeK/yiP0WeBeOPebEmOSp9y1VI5bTD4oChDYIgdAm1OCYr+2bNKKS
	 B4IBNegsyvLEEaBHQ1UgtNKj4C0T+7VtCsE7v1iCzkP91JmzBs3tXAgaltu7WgE05u6aE
	 9+feCd6eOeYNDnA6V8Gquzk/Et1yuK1NhxnlGa2I9p4NnE8Ql+3g+JyhZ1qJEKHzzUMKl
	 vtZn6UCMNw7Rz6ZmCnZ2UHXvEL6y5bmZwfxBhXV2qgAeSq2HELsLhtKRhop9CCwHIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpSDEeeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D81606A32D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 11:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpSDEeeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0632C1F00936;
	Tue,  8 Dec 2026 11:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727746;
	bh=AabiEPiK0a1pCqIpelBDi5A/KccnF3Upee4yajV+M48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KpSDEeeKtFNN1tT1vJ9NXbbteRXERzHEzzUPbXNMbNbpuvXoxwmY0/iDsLlVEdhjE
	 E70jzIAJ5R6EHzALcviLXdce+XWOSHGVZMuVG6SqA3ktK53MDhTG2l/uEBAN3G6BCl
	 bXFDgi+Gcs9RPuhdvs5oyznv8WpXWZDJJALrfmhn7sve/hsNQrmTHrw3pjYfUQ7ZGD
	 EYAqT500/7XJSuzxtZbJYaVKOtLNvXlOc4RRCx7XZM/z6ax0IWw7mNvh2HYB2z/9qY
	 apGkxE6hwbNEB+9y8uKfhXVzEywVVRZu6x/PKo+Y6jp/yVFzmVn4/KG0dyzMVxaEmE
	 3y8FNybi7seEg==
Message-ID: <sashiko-outbox-256246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] s390/vfio-ap: Fix resource handling for rejected
 AQIC enable requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208103550.408508-8-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-8-jjherne@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 11:02:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] s390/vfio-ap: patch ordering breaks build of 3 prior commits in
  series
--

commit 926bf789f35e924f722322b5e873387a4eee0922
Author: Jason J. Herne <jjherne@linux.ibm.com>

s390/vfio-ap: Fix resource handling for rejected AQIC enable requests

This commit changes vfio_ap_irq_enable() to release the newly pinned NIB
page and registered ISC whenever ap_aqic() does not return
AP_RESPONSE_NORMAL, instead of calling vfio_ap_irq_disable() on unexpected
responses, and stops logging AP_RESPONSE_OTHERWISE_CHANGED as a failure.

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index d019a2b48f95a..fd068bb6c722f 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -531,21 +535,24 @@ static struct ap_queue_status vfio_ap_irq_enable(st=
ruct vfio_ap_queue *q,
>  		q->saved_isc =3D isc;
>  		break;
>  	case AP_RESPONSE_OTHERWISE_CHANGED:
> -		/* We could not modify IRQ settings: clear new configuration */
> +	default:
> +		/*
> +		 * We could not modify IRQ settings: release the new configuration.
> +		 * Keep the previously saved configuration: for most responses the
> +		 * queue is still operational and the hardware may still be using it.
> +		 * If the queue is not operational the saved resources are released
> +		 * by the reset/unassign/remove paths.
> +		 */
>  		ret =3D kvm_s390_gisc_unregister(kvm, isc);
>  		if (ret)
>  			VFIO_AP_DBF_WARN("%s: kvm_s390_gisc_unregister: rc=3D%d isc=3D%d, apq=
n=3D%#04x\n",
>  					 __func__, ret, isc, q->apqn);
>  		vfio_unpin_pages(&q->matrix_mdev->vdev, nib, 1);
>  		break;
> -	default:
> -		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
> -			status.response_code);
> -		vfio_ap_irq_disable(q);
> -		break;
>  	}

[Severity: High]
Does ordering this patch after commit "s390/vfio-ap: Hold a private NIB
page reference when a reset is unconfirmed" leave the build broken in the
middle of the series?

That earlier commit adds a second bool must_unpin parameter to
vfio_ap_irq_disable() without updating this call in vfio_ap_irq_enable().
It and the next two commits then fail to compile until this patch removes
the call, breaking git bisect and standalone stable backporting.

Ordering this patch ahead of that commit, or updating the call site there,
would keep every commit in the series buildable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103550.4085=
08-1-jjherne@linux.ibm.com?part=3D7

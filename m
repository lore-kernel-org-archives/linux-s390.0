Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013444;
	b=b9nof7Gpb5kuVAQaireUoBfWD5UQtNqurJkLlXzlPo1mRAa9I3JAffEeXh+Gu1rExL8t
	 A+nL2stto8fKVmzHD6PD1SXGlXCVpyM21Ozgfe0rRmTFUJODnz6kAnZK74oYqq+F5n2Hf
	 iqWc8mATUCtHIPsCGSxzx97NhqVxQs5xcCilftrA3XE+JscZWhQhZXMZA3BVWnhDLjBjv
	 WeRctNzU7Uc/uFHkQUH3YMZu9nvZ9IRuBOdyyCUrKTx00XmHFt1rM4FwgacaG+EqK0TnN
	 DwHPvgjvdA2xOqIbnXUGRKdu6T/oPS2hfWW+8U7eE7qMLaC6xSvNw5xoJMb41srs77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RLKJ9sfFI5W4c44DSDKyvVJ36dWVCX2UZEXkIpOqJ60=;
	b=rzvB6D5Ujgnb+DgxwksMgyHfRV6YIBurWmEUpXk6se52+mhPPmo+rqu4L00XuTbtOFfu
	 g2vkyjxRsg8nOFoUvY4mKxHUXj2nYcBsibebISB1dOLf7cL6unasE1INYDEphRBnOuryn
	 1BB+z9kkZmVWvjYucPQDO2tWymQAMuLAg0uVbhZT+zZ8GCBN9CaZVklpgRKsaltSrY5dF
	 dm8NqcWKjymOiaofDzeW3NQ+3WLMAwut3vWNxTIRtGVdB7iggGj66u6bL7vLS2ghYEkCH
	 xZTp5YypdXdZWlnDzoaZkosKbRHcFCS08nnklLcG+8rLYJspVKYoEy4TqIxu7RVm9Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiY1smey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638B0606A33B;
	Wed, 23 Dec 2026 08:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiY1smey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D855D1F000DA;
	Wed, 23 Dec 2026 08:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013444;
	bh=RLKJ9sfFI5W4c44DSDKyvVJ36dWVCX2UZEXkIpOqJ60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OiY1smeypuRcruQXn4fOr9vLOm4UOGYJ/VMa065NYJ9NGtzefm10RzhQyE6eAWp1O
	 uuntnyrKkVPSr4aKa1kkh1XqwifSqs04zRMLNDg8bnOtUeqkhOcH9zACKmbTaIkXqL
	 BHAyL0LKPxqidp9ViGslyWixUpxbh9wQjiIyQPkOh2mTrvMz7CSVRY4caiDKsUQlxa
	 ZNh61dZWXQZq5w4304iRmROXDtXL7KheijD7u1dWh4YVj3zsG2tV99oxDWEYIfYOLY
	 O3HsS/YXKRQ2+7Lr6sahOOJBSwpHj8TxhVf2PHHeC09+j13tBDbohncSxhQkT5Q0zH
	 CopT3e8mBeYng==
Message-ID: <sashiko-outbox-285774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] PCI: Block IOMMU activity during slot and bus
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 08:10:43 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 4 and 5: no issues found.
- Patch 1 ("IOMMU: Add safe group handling for PCI resets"): 11
  potential issues (6 Medium, 5 Low)
- Patch 2 ("PCI: Retain slot and bus references during resets"): 6
  potential issues (2 Medium, 4 Low)
- Patch 3 ("PCI: Serialize hotplug resets and add locked bus wait"): 12
  potential issues (5 High, 2 Medium, 5 Low)
- Patch 6 ("PCI: Serialize public bridge resets with rescan/remove"): 7
  potential issues (6 High, 1 Low)
- Patch 7 ("PCI: Block IOMMU activity during slot and bus resets"): 13
  potential issues (6 High, 6 Medium, 1 Low)
- Patch 8 ("VFIO: PCI: Retain reset slot references"): 6 potential
  issues (1 High, 2 Medium, 3 Low)
- Patch 9 ("PCI: KUnit: Test IOMMU-aware slot and bus resets"): 10
  potential issues (1 High, 6 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 1-3 and
6-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223074336.1022=
834-1-jiangtianfeng@linux.alibaba.com

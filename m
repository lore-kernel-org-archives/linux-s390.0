Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622866;
	b=rnIakmmRzPP7ndGV9NQaajKdQhZXZtl1ZGwHtWnBTzJ2oEVfQ/w5zIqmBB1jPxRYjxDM
	 +uLEjg8XYV8Dui2KlacdzlSyGu7uABF4aLcv7cIy3XIGRQLgGc8bwcpQcGKsWjhkK19Jj
	 DkwRGzD+tOa5d2syGIcjPXyie+HNiJdeXw+tSP2Q56UPkr2SDRzQdNafmP8AphDN8Oc3Z
	 8af2+ra8fknDSp6klTc/W+FAhw6QZQhoqaf85fLXSxcCfFFPgnXaWUfQdZarXKJqN5Q6K
	 vW+Tn1Kxrx1JpaZvPpBPygfGwJY3bH+454cPCR3TEZdoqgVaoXGGzTfDe1haGfaSJOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TIbwmnDNFfY/N4Iyn6H3RN5oh/MBN6Iyi2IJ9eTEfHY=;
	b=gJOAP5wU5LZYRvW6Oz0GW/juJxEvz3RHhXlT4t6YNZNMQ5/YRAZCedfpBWBjfhsWTrkq
	 KaUkUjhxisK5YBKlklyl8RD/9h2mzHf/sHwVPPh4yW3la+J/BLyNOWIWMQIHbTwgHfhSl
	 0nAu+3G3JWaFcjZHbPYkFivQoETFktXKhwjm8KUrR3Wlr+qgGTdfrj2LSCgk9taiKm/vr
	 lMVTiMH2WJOugLHFGBt8aFgCzaxI7SlmcfNLVU+whgG+9kz5rPd1Jc4PEJqTg1YPW8tmc
	 ewGLVaXWUDFNe5crmMBLS3oxXrvJeQrcuX63iVCsL5Jq5NbOyFbYcNrSUKLR3wNEJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY0gFeYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AF2606A684;
	Wed, 30 Dec 2026 09:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY0gFeYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0D81F000D9;
	Wed, 30 Dec 2026 09:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622866;
	bh=TIbwmnDNFfY/N4Iyn6H3RN5oh/MBN6Iyi2IJ9eTEfHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nY0gFeYX2ByRXnOl7Kqo9VF1y0iMuYAXEz48l3VbtMqQ+wyB4pdxWx+TpqaanF88A
	 IW63NLsiIXl3OCvh/KgzlMoMIHL/Nlhh7devrysQbeJPpD1LyqsMdOVmUtPlysT3AO
	 LXK9AvAd1l0OTh/D9yLOfvhN5UgynuXt8iedtVPJZng0q0GQGbrdb6qdMwX7Kyt9vE
	 JDuygtj02UpJjZe9iBfQMoN1zetSpcCNXK6uFflUDUoV4fd/N3W2xkF/BGkVyUQlME
	 JSjtyMGKQwoKYh0pbyFdDotzyCddswpxb7Zr+xM339YHVXHihLjJJ0OVJNB/03YkFz
	 XM5BY5l+L8BRw==
Message-ID: <sashiko-outbox-292599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/9] PCI: Block IOMMU activity during slot and bus
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
 <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 30 Dec 2026 09:27:45 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 4 and 5: no issues found.
- Patch 1 ("IOMMU: Add safe group handling for PCI resets"): 12
  potential issues (5 Medium, 7 Low)
- Patch 2 ("PCI: Retain slot and bus references during resets"): 5
  potential issues (3 Medium, 2 Low)
- Patch 3 ("PCI: Serialize hotplug resets and add locked bus wait"): 10
  potential issues (1 High, 4 Medium, 5 Low)
- Patch 6 ("PCI: Serialize public bridge resets with rescan/remove"): 6
  potential issues (5 High, 1 Low)
- Patch 7 ("PCI: Block IOMMU activity during slot and bus resets"): 13
  potential issues (4 High, 7 Medium, 2 Low)
- Patch 8 ("VFIO: PCI: Retain reset slot references"): 7 potential
  issues (1 High, 3 Medium, 3 Low)
- Patch 9 ("PCI: KUnit: Test IOMMU-aware slot and bus resets"): 15
  potential issues (9 Medium, 6 Low)

Detailed reviews have been sent as separate replies to patches 1-3 and
6-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798619407.gi=
t.jiangtianfeng@linux.alibaba.com

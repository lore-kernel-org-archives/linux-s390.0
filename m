Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906212;
	b=QKDubaVUjMzuRQSjNTnYO9V9+LvWZLW6Zlv+FDvhMYCtLki1cF3Z56xkmPhO/ke0J7HG
	 fy22Nx513rbT+9ZxsrCrJIYnjUnM/PE5keFsBr4TctIUM4ytpGcZ+gqwSFY81BGsSbhtQ
	 57HH4tHCRGTx1UDwo0Uwdzf1U2cINVQ4v/mvs8ikkLWhdHlwfBW+6KqiU0j+VYwdxDwvt
	 E4G3vbsQSaaX6d3HSh1cNNBFieee5g6X9RT5zvjVSA0JvTkZV0k6saOMCmO7rdr5B05Yj
	 UThrWKXfqquHbrhMVCtFNLjayh4o3yV7Ciiq/3bgzBDx/S/EkG/m/ZNCvBM3WdUGJAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gCXKzfqRgQNjM0C4//Q0tStvsmjkTUp3r3f9KyWiwAU=;
	b=QtePiGzhm5aCBoei+XFqHnLj5qIncVrKHwe1kUztFggH5WIUxBSWi7RYeiLgwR3ytU0L
	 8yl5J6uLErtFKXpSEzZs32WYuCnHySn4T0pvqJEHcQ/RMx9cs5NC2d/N/o8Km/w/hz7R2
	 +3l8ZnKpj8vXmUqZE5+IHEDQ0quVRMMFuGBwcUVcrNn2b3ygRrnLSuaRqWqPcsctuXYuB
	 /JJ+TYxRBIj6PYyR1oxXzFyysPolCniyPQX1Z6pKg/oPJcyrGjljMuYVir3m7r0ZB3URm
	 A21YOf+IS9soWiRFANloW14CYD3FdwB6UMHOZoQzaWcQIGUtvL26ZQ/J8n7WblTk7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Pz8Hcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209E9606A325
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 12:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Pz8Hcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F811F00A04;
	Thu, 10 Dec 2026 12:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906211;
	bh=gCXKzfqRgQNjM0C4//Q0tStvsmjkTUp3r3f9KyWiwAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6Pz8Hcfd88TKQAMAes7dfLSsSu5x560G4GeItT5Q7pZj0qC2TKXc8kIzg3ZyxrU0
	 uktpxQpPAO6umFo7IFYJs1L84CSRTHDsdP7YqAZ0O7sx0/YDyP49hTv5LveylYQcxR
	 HKrmIhuFr51kJ3wLJTN+pnzOcZM1MZUGjWrovTk1C9al+mENdAv4HfomWIIcB1dn8X
	 Zar3Fn+sn1kk3U/+iNCHvD3ccxwxrhuBnpZWsVBaYow9NnjGxFniWKzt9sb6ZGPFSf
	 vD33UUp3AyQAd70yp9Cins5t2L/RG5bvR9nNMGd2nOBwf+DKbPnL00KsBytYh4gORr
	 vUcqgeIubzi8g==
Message-ID: <sashiko-outbox-261061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 12:36:51 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-6: no issues found.
- Patch 7 ("s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115613.2684=
136-1-hca@linux.ibm.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223290;
	b=CrLJqahco3MK5xqLz5eMcOnUmddvY2HdvoOqoVkebbNwrVaqzT++Zqy1Hpu1urCJDxge
	 dqvGMJeb40V2mb3wlHSxo4nA5aFcZc5dnFPTkobuAt0VtxN7fL7WD844qYymBNskBWIFX
	 7bkimje+SCByXyVdVA6YYAE/qPfz/B+NbTs4MLaZwFoQ/slYugirb5k87LR5vLZADYG8+
	 yDeex/fU9fuivK6RuXFnzrXEsHikOfwYdrPjbGM2cm6oCJzLrEryWd0foxS1cMjnFGGdi
	 rpmuFIBtNG0PANpCTTSyj5VX3c4a3pTaWBXKaap3Dxts4xzG7fwKi8y8ePwv2V87XYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=059Z/L4ty3gsetn5RTul10uuuLOTYpKKjhUUVgtPopc=;
	b=HrFubS/ScpoOmHk+1wuaWGqKge4Yqqpv8VU6WIj+fJuAv5T5o83tGkZOboQMQmtN4ZY2
	 Lgcl/LZ7Cn/MZ6j1ZweY2/38lpUqINOjEE1kVQPPgVeh7KJDAUHboB+VmwaFOJsJKRVUA
	 8T6p7OqI1KRmHglpRUEvXV8yc0W762YwSFQ/TaeXm8qL+6oBx9ZiF6xm5g6QVHy7U86pY
	 lYgluwPlrM7ZpmJJi8at9JQEHEYUWHvKcix315Wa9uXl6IYkc/HbWWSb8pIpp28paLIyh
	 D3BialeKu7yog+y/tuzjChTflAMYwH7HNtlxVL8Vz96uv9C7J+L7hSkfFENQBsckP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8dyB8Fy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D25606A6B6
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 14:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8dyB8Fy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474561F02804;
	Wed,  2 Dec 2026 14:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223290;
	bh=059Z/L4ty3gsetn5RTul10uuuLOTYpKKjhUUVgtPopc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8dyB8FyOaAERM/vBLMQQYPJ+x74jVyKXwF6ajbFahdTKr2gWhB964OgRssq6+r6m
	 FPyQoiPVmEEFFiI/T5MrtXuZDVYHWoHGc3JxshAjj7jcl0Sl6/65r/doiViNiuO9lV
	 aIKLN6cnNXnwvBC5W9koz8AGLMAte7vT+/qCH/JX+7Rn49hwNkGsLm4Jn1s80Kl7C4
	 /OGw3nrloWBaBs72fzep8RlJeoJx481O1oMxCIv5G8MsQYQvRxiFBEC1TZQ8hljl80
	 tUZSvsbQw7lJ/2IPOCu8cJvuy8NagvGNqFuWVHCftRdISCiBAVbijA2LgJhglecxgi
	 e2NPb6FBZVEpw==
Message-ID: <sashiko-outbox-246015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] KVM: s390: arm64: SMCCC, timers and IRQ line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steffen Eiden" <seiden@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:54:49 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1-6, 8, and 11: no issues found.
- Patch 7 ("KVM: s390: arm64: Enable full smccc support"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 9 ("KVM: s390: arm64: Provide timer infrastructure"): 1
  potential issue (1 Low)
- Patch 10 ("KVM: s390: arm64: Integrate guest timer"): 1 potential
  issue (1 Low)
- Patch 12 ("KVM: s390: arm64: Add IRQ line"): 1 potential issue (1
  Medium)

Detailed reviews have been sent as separate replies to patches 7, 9, 10,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-smccc-v1-0=
-48340e2737b6@linux.ibm.com

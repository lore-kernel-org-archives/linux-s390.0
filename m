Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783240;
	b=CuPpmkxqa/05+vMq++PAmH8J4HrwfsL3n64HVNjRGP97H55qLU3sWEktq5GYbcsGFh93
	 1qnrp0BB20pLWAfcUPkdqAUi2AtjDsogsz9JiTM+TgoA4F6XFf9ydphn7mRS/SdriimMv
	 7MqSevQ3JiHPpdQu5ziqlURq3DMx2zaF4CibNWLnE7KaFgh6kjCKGqnSieKjrJU8GbBOm
	 560em+4B9cp1ooRbytyiq0TNZpAL2YNisfgu3ZtFC5Ai41J864lmDaFleE8LwlQNye3MQ
	 8tdWHIw8Fjh31u0NQ+EFjMtDeodeSnoy9e+YIFzeA19L7bL8C3nnbPRgAMYSZkfbZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k28+cIytcXZH/AS9S9UEZyWdqqnAqUv5AC7egNrCPN0=;
	b=O0UegRRWXxlHcwsRSMaeSgwBTjGypAyFAx9m37R8+23gsCPzWOYTmOdYqo/QACqN4N9x
	 BbVI42R0tHpniOW58fTLDkjADeMb18NR12Le6GH3NmrrrEmDswUuWKsCqBcT0BDtugd/m
	 JghEtXnURYfIsYMp8ip4/Ow4ySGGzgkdPLApN1PcvxHgr/36P2Fy4fUxk6DDqe8SuMsAT
	 R+tMkvZ4nTdcf5HAWojgGqH0p+4PnrVNX5Ua0/qh7LVRE9jQvhFqZ8UQqf3YVSLEHKtb6
	 +gfwRVVcQIwEOXCRA72WjUUgJO/SbxSQWpOjQrZIT6WXHBes9gltz2D+ErSETIFpGjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICY0hwYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A69606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 02:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICY0hwYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3A7B1F00936;
	Wed,  9 Dec 2026 02:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783240;
	bh=k28+cIytcXZH/AS9S9UEZyWdqqnAqUv5AC7egNrCPN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ICY0hwYbi9VLbDZgrrEwlzQSnKwg9wT6tBQBfMNe1ui8jMPRU6EmqUEA5bgTHFR9u
	 LFAiYE64LIud6hfLBkKPcjuYZL3573cvjx/3+4F7Jndo9bf780z16nIMFv0ibnLqMA
	 KruAGUYhgKI5KmeTohBmvDXTYzFHCIGJ2VvUvG6Mpn+82jEZVzYkM81WLZheoRN0ic
	 hhAEeRTxE7Ugx8tzNh+FrBS8llum8BPUAYkj9DSj9VKwVZL/IaPM0GjfRJ+sYzI3Em
	 n9LwkTlS7s21tWbhh+VWn1Hn+qVJJoZLAkXiwf2XPOoQ7jv6lOEGMyfUaUMjyfiTfJ
	 4O94qwWLzKg7Q==
Message-ID: <sashiko-outbox-257886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks /
 re-enable HVO on s390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 02:27:19 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("mm/hugetlb_vmemmap: add arch hooks for live kernel p..."): 1
  potential issue (1 Low)
- Patch 3 ("s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP"): 3
  potential issues (2 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208133219.1559=
914-1-hca@linux.ibm.com

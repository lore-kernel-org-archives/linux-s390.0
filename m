Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405018;
	b=aLGFp3QfpSzYxaX/BstipOLw29x5xrOW2gIFb07+2B6OzrhqTvksZWzAMcyDsM6QGoYC
	 XbZKzY0rMDf5dd1xZVi+x9j15Q1S9B6jQqn8dayLkQonFTqAPwfD9sAstYFTHl+V+41XX
	 4jDz+UMTBCcWL05y+HWTelz/7yDuO4NJ8LZ1OKIpfAdMM4cTfv/BFxlwe/fURgQJSOmAC
	 /5D1XzMRYHe6H0CwZJqX2iXvenSk+2Gok9MT1VKbY0nCkUQiV+AYWENxbaB8lyodU/cyP
	 ze+cWsYWfYZ8fyfmjsA1ZvGx1aXoJz+qfIQG0r6RBFVeDXvlPBnBzdRRKoA6C2P4QFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=taF3HlGOqxP6uuPPlVJSghHXQjAtv7F2svRjizoZ5BY=;
	b=L8oKNcRNPPNj4T7v/vuptd+aETh34bMh//dItFs8De2bnZgH/858TVOfqvF66n/qNoVp
	 piqtxl7Nkkv/Ata233ig1gYKXth1L0+ot9LCIaRnYW4/2v5LSZysF447dOIZH6joBU7zF
	 nGh/5uLZI1dcLkvfuVWVc1YHEmjqofcAZs5YMqvltiehI8VQHYTfrOxO3y6vGCgP+O+sU
	 aXpYUqrKelbDCHR9Xmkofl2UEElaWZULePpc5m4lSKLIE9Dw+HSHGJbvVG8TE74MgQa8H
	 HDAIHkKB+kjEvOgAOT/f+t0UqksGV+wE2lbhqSOjGCK8q4YrK7E6Asr2EU4SGUI5Jqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+HczOZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8FA606A32C
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 17:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+HczOZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4171F00A06;
	Fri,  4 Dec 2026 17:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405018;
	bh=taF3HlGOqxP6uuPPlVJSghHXQjAtv7F2svRjizoZ5BY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+HczOZYOXEwo3nNqb7wSWFaNFDadosKTzmJjGqtOHR/KjHfqUz+tHF71zmZPQlS5
	 qFFjkgjaYGn+5fYkcxh5wChxZx+QeVL6CM4gEL+7E0LrOf8oiu2g9NTc0tgVoA3gbp
	 ilW/YDaoHauEE6L9iE2d569AMSxnNjm80uvQXC8bVNJeNrSiwgwiOumIMCu6dIGwVd
	 mHkN02dJf7niXVgjJHCqUs9ErKSDW0XixciYAmzxYa78HL8yLBd8mMAABgyHvqadKe
	 7Z0k8mg/5zr6/WTcnybafREUAMvvH7t09BPby2gW4ICdCbkPtGjyTYgJQK6XyJro6Y
	 67noA68nQLHCw==
Message-ID: <sashiko-outbox-250305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/5] KVM: s390: Even more fixes for 7.4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204163735.237528-1-imbrenda@linux.ibm.com>
References: <20261204163735.237528-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:23:38 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("KVM: s390: Only allocate page table when cmma is ena..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204163735.2375=
28-1-imbrenda@linux.ibm.com

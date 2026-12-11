Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001560;
	b=edlulc2ZStqh2ktGbc9I8oP8E/V1sQz8F44Qmt7xdWHw2oQelJZbOx/QrXZVxQmeOmdq
	 RKgGvIkuokm0000uWzisnR3NQwkK70EES31NQBcKYNjXpPg//HKr7DMADrWCcSzxDFUUA
	 i67F246PpFKd+a3dz6W2Mj3/iFrjOsVyz1vUcsmPtK6mat56nPBtpv/L0jdOfeK4L8v2R
	 BJLWMOW+/kIawWmak0ugUf9kziMLZ2dfVM8esC4elX0Eqbv1Xg39uAYeBDlE4JPbCwYuz
	 0vG2jj6Wlkkpg1rlwFxKrkhcyebEifuvTIWv+BRT83TfVFTXoJHaRyi+qsYnFKyC/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Eyq573FfdzmuWviOj4aUcwDFkqebL2qP9Pxt5cShXh4=;
	b=ilwmp+XAO0LGMp8EO71US5ZrbM0R8xdz77lDx1ibbACJCV3ZEBxfTUSaJdFOgMEaIkC1
	 G4rFQWR8D7G12QxACKZUwzhI59m8uag6qoGdez8lHG8MOpzaz9i9ACAESawY/ykWCnQ2C
	 LFsHGghDKaipWW5koJmcu+RVH5pCWVugn2a/+nS7/5oCQFvy6T084VlkbfcGwjfpnkX72
	 8As0IX1b2jdIQK5VY7Zdg0WlzIWAdh9Eyn50eVyhcWGP8Ia8ZOfensUekGqAEPXCVGh0k
	 QLRznW8OSUA+Phm3/iF9i436F8UM5TSKd14fpD/l2hxOnomP2zZMnE3EufnfT5h/bBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX8HydPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE11E606A327
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX8HydPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6094D1F01564;
	Fri, 11 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001560;
	bh=Eyq573FfdzmuWviOj4aUcwDFkqebL2qP9Pxt5cShXh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BX8HydPalZ0p7UhHk8kCCYAL5elIGWsjQI+VTBC5nNynoVMnNKNwlfjY6MsCZD2Vq
	 0PMi8aDKOMw9jxt7Tm4C99nJ8/JgazpyS0snsud6Mrank/hg16wFnFYHYF5l2Jp3vw
	 ppffwZtNz/qQiquf/LAZ7E40PF3SAitkrvbPxS8j9EAOPdc+DdoywKOYju6mWpInfi
	 OnOgWOvQHsxrQ/RvxBBwNBRUAOngM/rR8hPnU4F6ee6A7wcQ0qUsdWp+yJtpOcDN4l
	 j2nAAc2F/VOBYvN+AxpfDhSAl6lXQBtYZfy0J3jY9XowAhD2tQw+RtzaYKM/m8Yjty
	 7QLJ5mxtXECUA==
Message-ID: <sashiko-outbox-263777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] KVM: s390: Last fix series for 7.4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211141911.286908-1-imbrenda@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 15:06:00 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, 4, and 6: no issues found.
- Patch 3 ("KVM: s390: Properly unmap prefixes when moving or de..."): 1
  potential issue (1 High)
- Patch 5 ("KVM: s390: Prevent leak in dat_set_asce_limit()"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141911.2869=
08-1-imbrenda@linux.ibm.com

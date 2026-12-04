Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388053;
	b=VZ1Lj9DtWd3ikvn/hoiOzQA5XuY6UoCyTIpgKRjnya38WtxB24VpkfWxZY/KDlh534xy
	 i403m6Ol9IUyRQvRwinsUVjOU4CzmT2xefAWiNPYm0HEaU3Lsm6VeslyjGBgUDfCeAerm
	 NUCVV+jSK9DoxlvprafAD6SN7KO/2KH/NIn/xB547BwJW4jmlzzW7r0PEDtmg7USEDmDm
	 6luZjbjJ1c/cYcw+F5L4PR8V8eMQ4gdpCjwl/U2ZD5V5ylUgssxi+CCb/wy1fOKSDKqFm
	 0biVy9boHTvORdAxfrP7K2LXHnLSzPR0GcKNnHXpcxHuaE/jITl15NwUJnB1qXELM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kEiWuLk27XD8hqbaEFmoaL7SAQqplDn0wLw8I3cs8YU=;
	b=d2WqZ8QZRz3PMWoCC+JdX9mHGXSFAnLMoF5ukkDIOaqdl/wN/JeV4CDj79Bqe82FH2DO
	 1xs7jL20g/WvCcoT2v2tbsletbPQnTHkr6MlQOqgXJwn43n7fjZD/aA+SF6bg+f4jUNwB
	 7SroeFHB5qpAMg00gHzhvxsH/kwBZyNVN9rcc/cmY+r3BZEz8xbJ4H1jGgb1pH1ZvpM4Q
	 3/8b+eCinm443Z6wS94UfVhYr5+brF94XXkv9kbYlCroIVDkQaiOEytdrMiTIw8DpukSY
	 1mPs2hH3yyjjga9/nJ2siWyf3T2271JjULtgh4QqzjNsxiduSR9r6PdDsLPejEh9VKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btfJBArj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37528606A32C;
	Fri,  4 Dec 2026 12:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btfJBArj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DDD1F00897;
	Fri,  4 Dec 2026 12:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388052;
	bh=kEiWuLk27XD8hqbaEFmoaL7SAQqplDn0wLw8I3cs8YU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=btfJBArjy7TKd/KwsstgQuWpLii4yiaIQUOAuJbppdsGa2DXIXhYSZyYRHKMOKG5D
	 qcqDnfeqi8eyARXKqbdTTfeqEBTupji8UwR0o4cuPVz7NMNmM31Eh5jgoyety76S8i
	 u5FmIxS9ALO9F1UPW21C6HlG7oYiocgDvTBgfy1WuAW1CVkPLXXOcg+tBmrC6c5CEo
	 mVOett0aOMg3/ERywgD291BC15L7few0XqIzvqc6vB7y2yAm8qJRr3Ygk8b1tFy53W
	 a7lq1GatE3/uZmBwV+O4U6+1fiZNzcUGhkVLAATFFBZk4CroLNah/ptZeEidDJzCDK
	 i9ll7rMY++3ag==
Message-ID: <sashiko-outbox-249825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] s390: Host interrupt handling for SAE guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Grapentin" <gra@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:40:52 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 3 and 6: no issues found.
- Patch 1 ("s390/sae: Prepare handling host interrupts during SA..."): 1
  potential issue (1 Medium)
- Patch 2 ("s390/sae: Add sae_entry and sae_exit symbols"): 1 potential
  issue (1 Low)
- Patch 4 ("s390/irq: Add kvm_exit callback for arm-on-s390"): 1
  potential issue (1 Medium)
- Patch 5 ("KVM: s390: arm64: Enable host irq"): 1 potential issue (1
  Low)
- Patch 7 ("s390/nmi: Handle MCCKs for SAE guests"): 1 potential issue
  (1 Low)
- Patch 8 ("KVM: s390: arm64: Enable SError injection"): 1 potential
  issue (1 Low)
- Patch 9 ("KVM: s390: arm64: Enable mcck forwarding"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 10 ("s390/perf: Recognize SAE guests"): 1 potential issue (1
  High)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
5, and 7-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-host-irq-v=
1-0-a8387ee8a380@linux.ibm.com

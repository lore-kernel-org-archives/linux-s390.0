Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054740;
	b=azKCVI8Ko7uELFtpi38MqmxjvOzU/rhzCRj9v71WBrzjvRq1CQbOzxjFqPttnyiGg2rY
	 3Wrg9rH+Mj/0wjfw5oGlkOu0yhjtM4zVFIaQXWr1c8l5QwQ+KWIwl5nBQMziGcuVYhNFq
	 4BwSxkuahqrS6cj4STAn246986nyzVbT9TiTbdknCjsSryaPayNXqwtppAJlvwDTj5OFm
	 zEXfUgoZ4uOYNuMUCm2ff0Gt7sLsswrwjVxksB0704P+/WK3UcEEb+WgC+1GQnXYKH144
	 60t8xhVdGYQX4w4rF2F81Cx/n87IZETT6XFHzyDML4kx0Q6IniGRf60P94P32t6m1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054740;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=mCUD1XVLMV+E1AfX+AsHcom97RrSi1i1lm64QERO2Cw=;
	b=36F2F9/u0qoN5MeYSgTxUdmEf3O4o5XgBEoV1ohH/kQxPVp0co8f2tQjTQh2dwlCbVcY
	 6g20slWthDAcj/wMQ9Gq3soC4zTStRb3BD1bzKZyM3yr/dBkiP3zqSZ4Fp51nklkfn+a4
	 odhT1QLGc1PijKe/wihNMmYizllkfLjy9zGgpUydT2a3aVLZM9K1YkMKSTYWleSZaLaL7
	 6f3/VjEZpRBrzaElVy6lreUU2Csk6Y9QX225eQn/6RXrC8oe380csVCcI6ixKo0+kZPmK
	 4rcjRdIxdnzHqGtrKZbQXOQXUzdxujXjrXjdaz6/GopgDOEMD+mpNHxZT/AEoAEUPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GO51IYyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89D4606A31A;
	Wed, 23 Dec 2026 19:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GO51IYyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDC61F000D9;
	Wed, 23 Dec 2026 19:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054739;
	bh=mCUD1XVLMV+E1AfX+AsHcom97RrSi1i1lm64QERO2Cw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GO51IYyhQbf1xFvP4cEIF14ePx+ojuEJBDhYFRStglOhvorwacjSekZGYCRCRM3vG
	 QZrp0zcQ3NNnjXkPR1qNuIw6ZkmHKzocVS3PGxHFEauJvrz9jVkJpC3gm2PBSFSjbd
	 Efg9XzQoHAoj8r8soh++PIvE7oy7ReJ78PBxsLtzeK7LU00SMfZhrQZ6WpepCI8pRr
	 OPjDNwQ7Z32CwdP+n0R7h3CiI9eZEjSJ9LT/zZah4NHfMS5LzaYKtHmZEhMXVNOtUM
	 K5YjBL/8zf9gP+sqrWNYFYkC3lP2Jd3SjMGiC2YFEKq2+29aDl02HRMrWwLw/O6g2j
	 x00fvNu7ZoLcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC203808236;
	Wed, 23 Dec 2026 19:38:59 +0000 (UTC)
Subject: Re: [GIT PULL] more s390 updates for 7.5 merge window
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261223065930.3711947A74-agordeev@linux.ibm.com>
References: <20261223065930.3711947A74-agordeev@linux.ibm.com>
X-PR-Tracked-List-Id: <linux-s390.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261223065930.3711947A74-agordeev@linux.ibm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.5-2
X-PR-Tracked-Commit-Id: 49d56bdc3eff83b6810944008e782f343f347b63
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 50a3e5958f252937e69a920d5823601a60dd708f
Message-Id: <179805473806.1912100.12653019800333997539.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 19:38:58 +0000
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 07:59:30 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.5-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/50a3e5958f252937e69a920d5823601a60dd708f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

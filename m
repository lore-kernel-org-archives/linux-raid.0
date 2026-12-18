Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584215;
	b=R+tJCcvJ+VQyZdVFSrhbKagxAvRmu1fu8BSo5hjHcN4eiHSWlVHbw1q2jwO1jPMzsdOE
	 RLit3CY9JJfsFATtTEieVXcN+ILsfALlB/lGT0YJYAiEhA9musvelMwQa+ti3LhB/FK2w
	 cU6xy7hf90kOK/E4l4g2CEB883/d8abQzyuuHxtNlcyOAHM23SI6JeO3V8EE9Jimx25c8
	 gFW813oqEAV4pMNgGeesaM4v38FR5W99XWgs7lcKac7Itg98WgcFQT9VWTsv7rRx38rBS
	 TxIwvlWCS7RCAK6EBH+n4b3PYKPpsQ9EboOhREsBppGHUmzpfWChQegoB55h1RgMGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KIZRWS5pMLfx4rHy6g/NVm9e9kDQTp73pZ4DJIjPWwQ=;
	b=3cwWMguqrjr+4Qn5/7sX2zlI4yzC3K6FQO47t57e/t6rla/CEmDUb6fvxz1Hq2LNFZIh
	 qQNtdQh6Vs74Z8OW2KSYvMh0XkY061HBM7ugmIk8aI9iNz9hWlxTMcHkaMf8JNGDGBCqX
	 5lbSESwvBgQznC/+5eODL7r6Q/ZWd8VUpr9sSfok+GySe65+cnEBQtJ9eLtdtiH7/4MNN
	 Js7mGsrHp+qDSERwUPEUUCC6E0njConeehDEhgJmBObrtyJlJpPfUShic/OHZWYo9YsRW
	 xUkTyPd/ECuzuUdeXluBkwyRdBk4EIYsmWeiqL2xAt8bicBTP2r9we4VQzsCfg4oZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z97sURpU;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED463606A32D
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 08:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED463606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z97sURpU
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71e022635e7so934898eaf.2
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 00:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584214; x=1798189014; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KIZRWS5pMLfx4rHy6g/NVm9e9kDQTp73pZ4DJIjPWwQ=;
        b=z97sURpUr1tIZo/p0FHK/97vZFmStE+RZaUfC6SzSmdhiXBd6+TDQkbX/cDA9fpWcV
         +o4YaSF3ajVPaIoto9ITPf0zLA+u566mbfueW+m78Y2+njAQq2mWPNPUAkOxRT5M2nx1
         H7rpXSjeKBqqqgPW03vqsaFLicDUcsNeqn+RaZP6AntSdtITq+I50yYawvTXCc8U18TH
         ky3/Z4Qso5/FENncgLquzQyz+/CjqgNbo+ti9GtHnvQJMk/B1ZdD1hBbaQ+gjMywV0mC
         aeLIjoceJeYjbhvCeoZLHRtAUoo2/p4laaqs6AJo6YniehBgsAhDzVSDow8OEi3VVny4
         N2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584214; x=1798189014;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KIZRWS5pMLfx4rHy6g/NVm9e9kDQTp73pZ4DJIjPWwQ=;
        b=BRRurJI5zHuOE31qnCCQ4lL1nNN6dgrX67YjntzbzvR26G97JRSir6G3lGj2TG9AdE
         wtoFIcO3eJDEQajYbukU88Qw5x6hd6ZsTPAGOudAavB9NoI5yqKC6jLyBXLt6UOzMs5D
         NyXrKGKFgD0nmkjj0RLTyt+NhtWEVw7H7VSjIwfVvWbiHE3Ows8MNH3ecpejggmKBACi
         mP/emFhAB9LOFik9ad5eJVETlj4SB4PABzne8FcJt3dMkKAmoiyq8+vELeiJvgxpYaR5
         72vvElX0HRV7AfVLMDDKKPIycE4V8NJisNgsuhbE5s2aEnuJKO10wPsGR4V/W6cQHVyj
         xKbw==
X-Gm-Message-State: AB4q+uHsBl3QnoSrIdLnwXnqJcC1P2AXNuTgppM+6VY/28/NRMX45F9Q
	ZfB+mi03y4GyyJFNwyLOhr/sxqHIWajZ04C5mG9K6c6iCWGyJuLdM2E0J1tvCk1s3nI=
X-Gm-Gg: AZFdTZe6vg+4ST7GasKzDsiR3e/JhoFRwO5SGz5zwxXIVdf/QwW0tgMY+vX4eLswSFb
	7g5LgLa7ITavv5l4PeM1Q13aegXzYoz7WKsMPRvd5BqCmAmjlm750Vrkav/Fe85HPquW62mCR1G
	Jv0wa3n5aWkbjFw5DGJ8kz+2EAnuhK3qe3mgLw7iqWqD33EwDZSOsQSzyg4v3+3bxZoxUHmH/Mo
	DUHl4K0SQhH0jux9DojWPzZ3YXaKNd/s04EbTtSNPEcduUImioOoWJYEU9ztHZNoPPsgaHdMce5
	mMYmz3GKGPmp/7HSji1otlhaPDQkQM20zFcqcr+IFwJHnJv2seHGYR0Gk1+Jg54KqGp3olSmEcB
	66/6rsINL/6pOs1C+/KsWTQinIWCBc8gUIVCPsTrhnL9XoWCE0995Nowcwo56YbBx2V9MZK4g1T
	pJsIoWkC5PXMbUovpn8GOxI2gtGhzrnH24VjZrOmJF+QHrzNoEgFtwRYHqmq03IrHpk6ttn8Xwu
	b57djBgEaUaqYZuNCm4C6+vAC3GMPvmR0xyj6spnTwzM0U+vMavY99JzISMp6tQlD1mtkJyFHEN
	ZYZ5Q/Ngvo4cT0iWiBnvlDMjTrAeukFkjCpzLvpXeSr7I/IOjS2g28GL254ubnXeFPJnmXmOOjM
	OgPTiGeSsJZ9bR3bD16z5HI4UunZFrCpR4kpjYbrP97kcFevX0paZF9CPqeHnMyo4Tk+bZXC9ZF
	ajT+vDUlJa8WvGQPVGlfAVwZeAB9up2DGPZTbJjr6VEDgYyArTPi6blVWA0y+v8Jh6g4F6vh6qo
	LW8MBksS1dF9cGhp6KveLNsaKVw
X-Received: by 2002:a05:6820:1c86:b0:727:861b:a3b1 with SMTP id 006d021491bc7-727861ba5c4mr3018513eaf.9.1797584213803;
        Fri, 18 Dec 2026 00:56:53 -0800 (PST)
Received: from runnervmee2he.qtrmiorwypxulnanovj43eohub.jx.internal.cloudapp.net ([40.124.217.244])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-7253fb74736sm4205742eaf.14.2026.12.18.00.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:53 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: Re: Confirm subscription to netdev@vger.kernel.org
Date: Fri, 18 Dec 2026 08:56:52 +0000
Message-ID: <20261218085633.2003-1-ylh440104@gmail.com>
In-Reply-To: <1797583609-2631747-mlmmj-03c5fa11@vger.kernel.org>
References: <1797583609-2631747-mlmmj-03c5fa11@vger.kernel.org>
To: netdev+confsub-60af5fa95801f822@vger.kernel.org
Cc: linux-raid@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

confirm

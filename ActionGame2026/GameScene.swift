//
//  GameScene.swift
//  ActionGame2026
//
//  Created by  on 2026-03-26.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene, SKPhysicsContactDelegate {
    var sprite: SKSpriteNode!
    let spriteCategory1 : UInt32 = 0b1
    let spriteCategory2 : UInt32 = 0b10
    var opponentSprite : SKSpriteNode!
    var score: Int = 0
    let scoreLabel = SKLabelNode(fontNamed: "Chalkduster")
    var gameOver: Bool = false
    
    override func didMove(to view: SKView) {
        sprite = SKSpriteNode(imageNamed: "PlayerSprite")
        sprite.position = CGPoint(x: size.width / 2, y: (size.height / 12) * 1)
        sprite.size = CGSize(width: 100, height: 100)
        sprite.zRotation = CGFloat.pi
        
        opponentSprite = SKSpriteNode(imageNamed: "OpponentSprite")
        opponentSprite.position = CGPoint(x: GKRandomSource.sharedRandom().nextInt(upperBound: Int(size.width)), y: Int(size.height))
        
//        let downMovement = SKAction.move(to: CGPoint(x: size.width / 2, y: 0), duration: 1)
//        let upMovement = SKAction.move(to: CGPoint(x: size.width / 2, y: size.height), duration: 1)
//        let movement = SKAction.sequence([downMovement, upMovement])
//        opponentSprite.run(SKAction.repeatForever(movement))
  
        moveOpponent()
        
        sprite.physicsBody = SKPhysicsBody(circleOfRadius: 50)
        opponentSprite.physicsBody = SKPhysicsBody(circleOfRadius: 50)
        sprite.physicsBody?.categoryBitMask = spriteCategory1
        sprite.physicsBody?.contactTestBitMask = spriteCategory1
        sprite.physicsBody?.collisionBitMask = spriteCategory1
        opponentSprite.physicsBody?.categoryBitMask = spriteCategory1
        opponentSprite.physicsBody?.contactTestBitMask = spriteCategory1
        opponentSprite.physicsBody?.collisionBitMask = spriteCategory1
        
        addChild(sprite)
        addChild(opponentSprite)
        
        self.physicsWorld.contactDelegate = self
        
        scoreLabel.text = "Score: \(score)"
        scoreLabel.fontSize = 65
        scoreLabel.fontColor = UIColor.white
        scoreLabel.position = CGPoint(x: size.width / 2, y: (size.height / 12) * 11)
        addChild(scoreLabel)
    }
    
    func moveOpponent() {
        opponentSprite.run(SKAction.move(to: CGPoint(x: GKRandomSource.sharedRandom().nextInt(upperBound: Int(size.width)), y: Int(size.height)), duration: 0), completion: { [unowned self] in
            
            if gameOver == false {
                let randomX = Int(opponentSprite.position.x)
                let y = 0
                let movement = SKAction.move(to: CGPoint(x: randomX, y: y), duration: 2)
                opponentSprite.run(movement, completion: { [unowned self] in
                    score -= 1
                    
                    if score < 0 { gameOver = true }
                    
                    if gameOver == false {
                        scoreLabel.text = "Score: \(score)"
                        self.moveOpponent()
                    } else {
                        scoreLabel.text = "Game Over"
                    }
                })
            }
        })}
    
    func didBegin(_ contact: SKPhysicsContact) {
        score += 1
        scoreLabel.text = "Score: \(score)"
        opponentSprite.removeAllActions()
        moveOpponent()
    }
    
    func touchDown(atPoint pos : CGPoint) {
    }
    
    func touchMoved(toPoint pos : CGPoint) {
    }
    
    func touchUp(atPoint pos : CGPoint) {
        if gameOver == false {
            sprite.run(SKAction.move(to: CGPoint(x: pos.x, y: (size.height / 12) * 1), duration: 0.5))
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { self.touchDown(atPoint: t.location(in: self)) }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { self.touchMoved(toPoint: t.location(in: self)) }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { self.touchUp(atPoint: t.location(in: self)) }
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { self.touchUp(atPoint: t.location(in: self)) }
    }
    
    
    override func update(_ currentTime: TimeInterval) {
        // Called before each frame is rendered
    }
}
